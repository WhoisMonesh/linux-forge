#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/beacon
cat <<'EOF' > /opt/gitops/jenkins/beacon/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-bea / ci071)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build beacon' } }
  }
}
EOF
