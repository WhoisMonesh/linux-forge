#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/nova
cat <<'EOF' > /opt/gitops/jenkins/nova/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-nov / ci114)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build nova' } }
  }
}
EOF
