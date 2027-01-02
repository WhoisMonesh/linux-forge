#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/peak
cat <<'EOF' > /opt/gitops/jenkins/peak/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-pea / ci120)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build peak' } }
  }
}
EOF
