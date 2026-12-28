#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/kite
cat <<'EOF' > /opt/gitops/jenkins/kite/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-kit / ci100)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI100') { steps { sh 'echo build kite' } }
  }
}
EOF
