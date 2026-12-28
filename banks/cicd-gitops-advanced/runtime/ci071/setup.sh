#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/beacon
cat <<'EOF' > /opt/gitops/jenkins/beacon/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-bea / ci071)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI071') { steps { sh 'echo build beacon' } }
  }
}
EOF
