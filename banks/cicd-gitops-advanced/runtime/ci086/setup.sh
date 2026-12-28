#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/fiber
cat <<'EOF' > /opt/gitops/jenkins/fiber/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-fib / ci086)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI086') { steps { sh 'echo build fiber' } }
  }
}
EOF
