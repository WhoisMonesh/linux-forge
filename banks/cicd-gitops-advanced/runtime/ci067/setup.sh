#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/theta
cat <<'EOF' > /opt/gitops/jenkins/theta/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-the / ci067)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI067') { steps { sh 'echo build theta' } }
  }
}
EOF
