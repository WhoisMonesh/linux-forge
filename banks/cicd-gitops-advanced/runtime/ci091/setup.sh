#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/glide
cat <<'EOF' > /opt/gitops/jenkins/glide/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-gli / ci091)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build glide' } }
  }
}
EOF
