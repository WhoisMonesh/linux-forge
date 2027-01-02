#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/gamma
cat <<'EOF' > /opt/gitops/jenkins/gamma/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-gam / ci063)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build gamma' } }
  }
}
EOF
