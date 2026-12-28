#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/falcon
cat <<'EOF' > /opt/gitops/jenkins/falcon/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-fal / ci085)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI085') { steps { sh 'echo build falcon' } }
  }
}
EOF
