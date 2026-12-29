#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/cipher
cat <<'EOF' > /opt/gitops/jenkins/cipher/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-cip / ci075)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build cipher' } }
  }
}
EOF
