#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/kernel
cat <<'EOF' > /opt/gitops/jenkins/kernel/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ker / ci099)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build kernel' } }
  }
}
EOF
