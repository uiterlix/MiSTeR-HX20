// The built-in LCD in the plain (not the deck) picture, and the colours of an
// LCD in that picture.
//
// The look is that of the deck view: dark dots on grey glass, with a lighter
// edge on the right and at the bottom of each dot, the gap of the dot matrix.
// The deck view darkens the photo's own glass to 9/32 (hx20_deck.sv, shade);
// here the glass is the average colour of that photo's LCD area.
//
// The picture has 1280 pixels per line: two per step of hcnt. A gap is given
// for each of the two halves.
module hx20_lcd_video (
    input  wire        clk,
    input  wire        ce_pix,
    input  wire  [9:0] hcnt,
    input  wire  [9:0] vcnt,
    input  wire        half_size,       // dots of 2 x 2 steps instead of 4 x 4
    input  wire  [9:0] x0,          // first dot
    input  wire  [9:0] y0,

    // Dot look-up in the LCD's RAM; the answer takes three clocks.
    output wire        dot_area,
    output wire  [6:0] dot_x,
    output wire  [5:0] dot_y,
    input  wire        dot_on,

    output reg         area,        // glass, with a margin around the dots
    output reg         on,
    output reg   [1:0] gap0, gap1   // left, right half: see hx20_lcd_colour
);
    wire [9:0] w = half_size ? 10'd240 : 10'd480;
    wire [9:0] h = half_size ? 10'd64  : 10'd128;
    wire [9:0] m = half_size ? 10'd4   : 10'd8;
    wire [9:0] dx = hcnt - x0, dy = vcnt - y0;

    assign dot_area = (hcnt >= x0) && (hcnt < x0 + w) && (vcnt >= y0) && (vcnt < y0 + h);
    assign dot_x    = half_size ? dx[7:1] : dx[8:2];
    assign dot_y    = half_size ? {1'b0, dy[5:1]} : {1'b0, dy[6:2]};

    // The answer for a step is there two steps later; the rest waits for it.
    reg       area_1, dots_1;
    reg [1:0] gap0_1, gap1_1;
    always @(posedge clk) if (ce_pix) begin
        area_1 <= (hcnt >= x0 - m) && (hcnt < x0 + w + m) && (vcnt >= y0 - m) && (vcnt < y0 + h + m);
        dots_1 <= dot_area;
        if (half_size) begin
            gap0_1 <= {1'b0, dy[0]};
            gap1_1 <= {dx[0], dy[0]};
        end else begin
            gap0_1 <= {2{(dx[1:0] == 2'd3) || (dy[1:0] == 2'd3)}};
            gap1_1 <= {2{(dx[1:0] == 2'd3) || (dy[1:0] == 2'd3)}};
        end
        area <= area_1;
        on   <= dots_1 && dot_on;
        gap0 <= gap0_1;
        gap1 <= gap1_1;
    end
endmodule

// gap: 0 the dot itself; 2, 3 the gap, half-way to the glass as in the deck
// view; 1 a gap as wide as the dot, which is made fainter to keep the dots as
// dark on average.
module hx20_lcd_colour (
    input  wire        on,
    input  wire  [1:0] gap,
    output wire [23:0] rgb
);
    assign rgb = !on    ? 24'h8A8A85 :
                 gap[1] ? 24'h585855 :
                 gap[0] ? 24'h40403D : 24'h272725;
endmodule
