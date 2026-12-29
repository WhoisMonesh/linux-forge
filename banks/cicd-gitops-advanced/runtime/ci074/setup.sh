#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/cedar
cat <<'EOF' > /opt/gitops/jenkins/cedar/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ced / ci074)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build cedar' } }
  }
}
EOF
