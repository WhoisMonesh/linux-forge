#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/omega
cat <<'EOF' > /opt/gitops/jenkins/omega/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ome / ci068)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI068') { steps { sh 'echo build omega' } }
  }
}
EOF
