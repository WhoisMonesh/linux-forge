#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/gamma
cat <<'EOF' > /opt/gitops/jenkins/gamma/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-gam / ci063)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI063') { steps { sh 'echo build gamma' } }
  }
}
EOF
