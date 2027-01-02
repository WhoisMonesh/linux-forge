#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/comet
cat <<'EOF' > /opt/gitops/jenkins/comet/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-com / ci078)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build comet' } }
  }
}
EOF
