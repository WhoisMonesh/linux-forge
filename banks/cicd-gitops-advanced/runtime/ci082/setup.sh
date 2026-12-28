#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/echo
cat <<'EOF' > /opt/gitops/jenkins/echo/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ech / ci082)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI082') { steps { sh 'echo build echo' } }
  }
}
EOF
