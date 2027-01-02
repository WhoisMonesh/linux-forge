#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/orbit
cat <<'EOF' > /opt/gitops/jenkins/orbit/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-orb / ci117)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build orbit' } }
  }
}
EOF
