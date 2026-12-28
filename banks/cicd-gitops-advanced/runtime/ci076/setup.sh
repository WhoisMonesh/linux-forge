#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/cloud
cat <<'EOF' > /opt/gitops/jenkins/cloud/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-clo / ci076)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI076') { steps { sh 'echo build cloud' } }
  }
}
EOF
