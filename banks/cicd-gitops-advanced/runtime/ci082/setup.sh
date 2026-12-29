#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/echo
cat <<'EOF' > /opt/gitops/jenkins/echo/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ech / ci082)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build echo' } }
  }
}
EOF
