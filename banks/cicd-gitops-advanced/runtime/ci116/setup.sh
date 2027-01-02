#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/onyx
cat <<'EOF' > /opt/gitops/jenkins/onyx/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ony / ci116)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build onyx' } }
  }
}
EOF
