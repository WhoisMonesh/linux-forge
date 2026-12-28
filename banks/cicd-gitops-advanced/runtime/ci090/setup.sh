#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/fusion
cat <<'EOF' > /opt/gitops/jenkins/fusion/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-fus / ci090)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI090') { steps { sh 'echo build fusion' } }
  }
}
EOF
