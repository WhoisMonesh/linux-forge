#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/comet
cat <<'EOF' > /opt/gitops/jenkins/comet/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-com / ci078)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI078') { steps { sh 'echo build comet' } }
  }
}
EOF
