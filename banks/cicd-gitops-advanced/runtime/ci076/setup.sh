#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/cloud
cat <<'EOF' > /opt/gitops/jenkins/cloud/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-clo / ci076)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build cloud' } }
  }
}
EOF
