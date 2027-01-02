#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/cedar
cat <<'EOF' > /opt/gitops/jenkins/cedar/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ced / ci074)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build cedar' } }
  }
}
EOF
