#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/oxide
cat <<'EOF' > /opt/gitops/jenkins/oxide/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-oxi / ci119)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI119') { steps { sh 'echo build oxide' } }
  }
}
EOF
