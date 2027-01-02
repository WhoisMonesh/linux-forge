#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/beacon
cat <<'EOF' > /opt/gitops/jenkins/beacon/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-bea / ci071)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build beacon' } }
  }
}
EOF
