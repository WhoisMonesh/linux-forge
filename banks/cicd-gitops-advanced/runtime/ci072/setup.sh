#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/bridge
cat <<'EOF' > /opt/gitops/jenkins/bridge/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-bri / ci072)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI072') { steps { sh 'echo build bridge' } }
  }
}
EOF
