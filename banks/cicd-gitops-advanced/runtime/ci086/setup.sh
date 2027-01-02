#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/fiber
cat <<'EOF' > /opt/gitops/jenkins/fiber/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-fib / ci086)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build fiber' } }
  }
}
EOF
