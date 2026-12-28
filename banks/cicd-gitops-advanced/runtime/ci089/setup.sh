#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/frost
cat <<'EOF' > /opt/gitops/jenkins/frost/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-fro / ci089)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI089') { steps { sh 'echo build frost' } }
  }
}
EOF
