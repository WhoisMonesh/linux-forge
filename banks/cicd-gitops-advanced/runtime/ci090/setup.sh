#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/fusion
cat <<'EOF' > /opt/gitops/jenkins/fusion/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-fus / ci090)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build fusion' } }
  }
}
EOF
