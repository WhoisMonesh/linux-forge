#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/cipher
cat <<'EOF' > /opt/gitops/jenkins/cipher/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-cip / ci075)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI075') { steps { sh 'echo build cipher' } }
  }
}
EOF
