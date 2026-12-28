#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/jet
cat <<'EOF' > /opt/gitops/jenkins/jet/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-jet / ci098)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI098') { steps { sh 'echo build jet' } }
  }
}
EOF
