#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/kite
cat <<'EOF' > /opt/gitops/jenkins/kite/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-kit / ci100)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build kite' } }
  }
}
EOF
