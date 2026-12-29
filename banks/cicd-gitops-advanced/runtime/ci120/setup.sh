#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/peak
cat <<'EOF' > /opt/gitops/jenkins/peak/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-pea / ci120)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build peak' } }
  }
}
EOF
