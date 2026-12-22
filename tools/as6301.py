#!/usr/bin/env python3
"""Small two-pass assembler for the HD6301 (the HX-20's CPU).

usage: as6301.py SOURCE.asm OUT.bin [--list FILE] [-D NAME=VALUE ...]

Labels start in the first column (a colon after them is optional), comments
with ';'. Numbers: 10, $0A, %1010, 'c'. Expressions: + - * / & | ~ ( ) and <x
(low byte), >x (high byte). Directives: ORG, EQU, FCB (also "text"), FDB, RMB,
INCLUDE "file", and IF expression / ELSE / ENDIF (not nested; names in the
expression must be known by then).
Direct addressing is used for addresses below $100 that are known in pass 1.
AIM, OIM, EIM and TIM: "AIM #n,addr" or "AIM #n,off,X".
"""
import argparse
import os
import re

INH = {k: int(v, 16) for k, v in (x.split("=") for x in """NOP=01 LSRD=04 ASLD=05 LSLD=05 TAP=06 TPA=07
INX=08 DEX=09 CLV=0A SEV=0B CLC=0C SEC=0D CLI=0E SEI=0F SBA=10 CBA=11 TAB=16 TBA=17 XGDX=18 DAA=19 SLP=1A ABA=1B
TSX=30 INS=31 PULA=32 PULB=33 DES=34 TXS=35 PSHA=36 PSHB=37 PULX=38 RTS=39 ABX=3A RTI=3B PSHX=3C MUL=3D WAI=3E
SWI=3F""".split())}
BRA = {n: 0x20 + i for i, n in enumerate(
    "BRA BRN BHI BLS BCC BCS BNE BEQ BVC BVS BPL BMI BGE BLT BGT BLE".split())}
BRA.update(BHS=0x24, BLO=0x25, BSR=0x8D)
# immediate opcode, size of the immediate; +$10 direct, +$20 indexed, +$30 extended
ACC = {}
for i, n in enumerate(["SUB", "CMP", "SBC", None, "AND", "BIT", "LDA", "STA", "EOR", "ADC", "ORA", "ADD"]):
    if n:
        ACC[n + "A"] = (0x80 + i, 1)
        ACC[n + "B"] = (0xC0 + i, 1)
ACC.update(SUBD=(0x83, 2), ADDD=(0xC3, 2), LDD=(0xCC, 2), STD=(0xCD, 2), CPX=(0x8C, 2), JSR=(0x8D, 2),
           LDS=(0x8E, 2), STS=(0x8F, 2), LDX=(0xCE, 2), STX=(0xCF, 2))
NOIMM = {"STAA", "STAB", "STD", "JSR", "STS", "STX"}
RMW = dict(NEG=0, COM=3, LSR=4, ROR=6, ASR=7, ASL=8, LSL=8, ROL=9, DEC=10, INC=12, TST=13, JMP=14, CLR=15)
BITS = dict(AIM=0x71, OIM=0x72, EIM=0x75, TIM=0x7B)


class Asm:
    def __init__(self, source, defines=None):
        self.sym = dict(defines or {})
        self.lines, self.where = [], []
        self.read(source)

    def read(self, path):
        for n, line in enumerate(open(path).read().rstrip("\n").split("\n"), 1):
            m = re.fullmatch(r'\s+INCLUDE\s+"([^"]+)".*', line, re.I)
            if m:
                self.read(os.path.join(os.path.dirname(path), m.group(1)))
            else:
                self.lines.append(line)
                self.where.append("%s line %d" % (os.path.basename(path), n))

    def value(self, e, final):
        e = e.strip()
        hi = e[0] == ">"
        lo = e[0] == "<"
        if hi or lo:
            e = e[1:]
        known = True

        def name(m):
            nonlocal known
            if m.group(0) == "*":
                return m.group(0)
            if m.group(0) not in self.sym:
                if final:
                    raise ValueError("unknown name " + m.group(0))
                known = False
                return "0"
            return str(self.sym[m.group(0)])
        e = re.sub(r"'(.)'", lambda m: str(ord(m.group(1))), e)
        e = re.sub(r"\$([0-9A-Fa-f]+)", lambda m: str(int(m.group(1), 16)), e)
        e = re.sub(r"%([01]+)", lambda m: str(int(m.group(1), 2)), e)
        e = re.sub(r"[A-Za-z_.][\w.]*", name, e)
        if not re.fullmatch(r"[0-9+\-*/&|~() ]+", e):
            raise ValueError("bad expression")
        v = eval(e.replace("/", "//"), {"__builtins__": {}})
        return (v >> 8 & 255 if hi else v & 255 if lo else v), known

    def one(self, op, arg, pc, final):
        def val(e, size):
            v, k = self.value(e, final)
            if final and not -(1 << 8 * size - 1) <= v < 1 << 8 * size:
                raise ValueError("%d does not fit" % v)
            return v & ((1 << 8 * size) - 1), k

        def w(v):
            return [v >> 8, v & 255]
        if op in INH and not arg:
            return [INH[op]]
        if op in BRA:
            v, _ = self.value(arg, final)
            d = v - pc - 2
            if final and not -128 <= d < 128:
                raise ValueError("branch too far (%d)" % d)
            return [BRA[op], d & 255]
        if op[:-1] in RMW and op[-1] in "AB" and not arg and op[:-1] != "JMP":
            return [(0x40 if op[-1] == "A" else 0x50) + RMW[op[:-1]]]
        if op in BITS:
            imm, rest = arg.split(",", 1)
            n = val(imm.strip()[1:], 1)[0]
            if rest.upper().replace(" ", "").endswith(",X"):
                return [BITS[op] - 0x10, n, val(rest.rsplit(",", 1)[0], 1)[0]]
            return [BITS[op], n, val(rest, 1)[0]]
        idx = re.fullmatch(r"(.*),\s*[Xx]", arg)
        if op in RMW:
            if idx:
                return [0x60 + RMW[op], val(idx.group(1) or "0", 1)[0]]
            return [0x70 + RMW[op]] + w(val(arg, 2)[0])
        if op in ACC:
            code, size = ACC[op]
            if arg.startswith("#"):
                if op in NOIMM:
                    raise ValueError("no immediate form")
                v = val(arg[1:], size)[0]
                return [code] + (w(v) if size == 2 else [v])
            if idx:
                return [code + 0x20, val(idx.group(1) or "0", 1)[0]]
            v, known = val(arg, 2)
            if known and v < 256 and self.direct.setdefault(self.n, True):
                return [code + 0x10, v]
            self.direct.setdefault(self.n, False)
            return [code + 0x30] + w(v)
        raise ValueError("unknown instruction " + op)

    def run(self):
        self.direct = {}
        for final in (False, True):
            pc, out, start, lst, skip = 0, bytearray(), None, [], False
            for self.n, line in enumerate(self.lines, 1):
                m = re.fullmatch(r"""((?:[^;"']|"[^"]*"|'.')*)(;.*)?""", line)
                body = (m.group(1) if m else line).rstrip()
                label, rest = re.fullmatch(r"([A-Za-z_.][\w.]*)?:?\s*(.*)", body).groups()
                op, _, arg = rest.partition(" ")
                op, arg = op.upper(), arg.strip()
                try:
                    code = []
                    if op == "IF":
                        skip = not self.value(arg, True)[0]
                    elif op == "ELSE":
                        skip = not skip
                    elif op == "ENDIF":
                        skip = False
                    if skip or op in ("IF", "ELSE", "ENDIF"):
                        continue
                    if op == "EQU":
                        self.sym[label] = self.value(arg, final)[0]
                        continue
                    if label:
                        if not final and label in self.sym:
                            raise ValueError("double label " + label)
                        if final and self.sym[label] != pc:
                            raise ValueError("label moved")
                        self.sym[label] = pc
                    if op == "ORG":
                        pc = self.value(arg, final)[0]
                        start = pc if start is None else start
                        out += bytes(pc - start - len(out))
                    elif op == "RMB":
                        code = [0] * self.value(arg, final)[0]
                    elif op in ("FCB", "FDB"):
                        for part in re.findall(r"""\s*("[^"]*"|(?:'.'|[^,"])+)\s*,?""", arg):
                            if part[0] == '"':
                                code += part[1:-1].encode("latin-1")
                            else:
                                v = self.value(part, final)[0]
                                code += [v & 255] if op == "FCB" else [v >> 8 & 255, v & 255]
                    elif op:
                        code = self.one(op, arg, pc, final)
                except Exception as e:
                    raise SystemExit("%s: %s\n    %s" % (self.where[self.n - 1], e, line))
                lst.append("%04X %-12s %s" % (pc, bytes(code[:5]).hex(), line))
                out += bytes(code)
                pc += len(code)
        self.listing = "\n".join(lst) + "\n"
        self.start = start
        return bytes(out)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("source")
    ap.add_argument("out")
    ap.add_argument("--list")
    ap.add_argument("-D", action="append", default=[], metavar="NAME=VALUE")
    a = ap.parse_args()
    asm = Asm(a.source, {k: int(v, 0) for k, v in (d.split("=") for d in a.D)})
    code = asm.run()
    open(a.out, "wb").write(code)
    if a.list:
        open(a.list, "w").write(asm.listing)
    print("%s: $%04X-$%04X, %d bytes" % (a.out, asm.start, asm.start + len(code) - 1, len(code)))


if __name__ == "__main__":
    main()
