#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/forge
cat <<'EOF' > /opt/gitops/jenkins/forge/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-for / ci088)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI088') { steps { sh 'echo build forge' } }
  }
}
EOF
