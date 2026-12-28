#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/oasis
cat <<'EOF' > /opt/gitops/jenkins/oasis/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-oas / ci115)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI115') { steps { sh 'echo build oasis' } }
  }
}
EOF
