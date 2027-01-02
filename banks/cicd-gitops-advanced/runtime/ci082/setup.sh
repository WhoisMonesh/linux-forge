#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/echo
cat <<'EOF' > /opt/gitops/jenkins/echo/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ech / ci082)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build echo' } }
  }
}
EOF
