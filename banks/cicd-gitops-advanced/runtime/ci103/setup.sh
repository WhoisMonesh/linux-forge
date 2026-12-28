#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/legacy
cat <<'EOF' > /opt/gitops/jenkins/legacy/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-leg / ci103)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI103') { steps { sh 'echo build legacy' } }
  }
}
EOF
