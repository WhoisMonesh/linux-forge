#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/nova
cat <<'EOF' > /opt/gitops/jenkins/nova/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-nov / ci114)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI114') { steps { sh 'echo build nova' } }
  }
}
EOF
