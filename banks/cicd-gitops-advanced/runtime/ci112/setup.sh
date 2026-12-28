#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/nimbus
cat <<'EOF' > /opt/gitops/jenkins/nimbus/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-nim / ci112)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI112') { steps { sh 'echo build nimbus' } }
  }
}
EOF
