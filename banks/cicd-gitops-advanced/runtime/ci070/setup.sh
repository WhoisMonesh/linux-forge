#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/atlas
cat <<'EOF' > /opt/gitops/jenkins/atlas/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-atl / ci070)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI070') { steps { sh 'echo build atlas' } }
  }
}
EOF
