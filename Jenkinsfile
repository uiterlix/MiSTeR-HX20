// Builds the MiSTer core (output_files/HX20.rbf) with Quartus Prime Lite in a
// Kubernetes pod and archives the RBF and the timing/fit reports.
//
// The Quartus image is Quartus Prime Lite 17.0.2 for Cyclone V, the version
// recommended for MiSTer cores (no license needed). It is ~3 GB: the first
// build on a node spends a while pulling it. k3s pulls through the Docker Hub
// cache on the home network (k3s/registries.yaml in the Jenkins repo).
pipeline {
  agent {
    kubernetes {
      yaml """
apiVersion: v1
kind: Pod
spec:
  containers:
  - name: quartus
    image: theypsilon/quartus-lite-c5:17.0.2
    command:
    - sleep
    args:
    - 9999999
    # The fitter peaks at ~2.5 GB; more CPU makes the build faster.
    resources:
      requests:
        cpu: "5"
        memory: 4Gi
      limits:
        memory: 6Gi
"""
    }
  }

  options {
    timeout(time: 90, unit: 'MINUTES')
    disableConcurrentBuilds()
    buildDiscarder(logRotator(numToKeepStr: '20', artifactNumToKeepStr: '10'))
  }

  environment {
    CORE_NAME = 'HX20'
  }

  stages {
    stage('Synthesize') {
      steps {
        container('quartus') {
          sh '''
            set -e
            # Use quartus_sh from PATH, or find it in the usual install locations.
            if ! command -v quartus_sh >/dev/null 2>&1; then
              QBIN=$(ls -d /opt/*/*/quartus/bin /opt/*/quartus/bin /opt/*/*/*/quartus/bin 2>/dev/null | head -n 1)
              [ -n "$QBIN" ] || { echo "quartus_sh not found"; exit 1; }
              export PATH="$QBIN:$PATH"
            fi
            quartus_sh --version | head -n 3

            quartus_sh --flow compile "$CORE_NAME"
          '''
        }
      }
    }

    stage('Check timing') {
      steps {
        sh '''
          grep -E "^(Type|Slack)" "output_files/$CORE_NAME.sta.summary" | paste - - | sort -t: -k3 -n | head -n 5
        '''
        script {
          // Negative slack still gives a working core most of the time, but
          // should be looked at: mark the build unstable instead of failing it.
          def negative = sh(returnStatus: true,
                            script: "grep -q 'Slack : -' output_files/${env.CORE_NAME}.sta.summary") == 0
          if (negative) {
            unstable('Timing not met: negative slack in output_files/' + env.CORE_NAME + '.sta.summary')
          }
        }
      }
    }

    stage('Archive') {
      steps {
        sh '''
          STAMP="$(date +%Y%m%d)-$(git rev-parse --short HEAD)"
          mkdir -p dist
          cp "output_files/$CORE_NAME.rbf" "dist/${CORE_NAME}_${STAMP}.rbf"
        '''
        archiveArtifacts artifacts: 'dist/*.rbf', fingerprint: true
      }
    }
  }

  post {
    always {
      archiveArtifacts artifacts: 'output_files/*.summary, output_files/*.flow.rpt, output_files/*.sta.rpt',
                       allowEmptyArchive: true
    }
    success {
      echo "Core built: dist/${CORE_NAME}_<date>-<commit>.rbf"
    }
    failure {
      echo "Core build failed, see output_files/*.rpt in the archived artifacts."
    }
  }
}
