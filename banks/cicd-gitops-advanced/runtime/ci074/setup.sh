#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/cedar
cat <<'EOF' > /opt/gitops/jenkins/cedar/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ced / ci074)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI074') { steps { sh 'echo build cedar' } }
  }
}
EOF
