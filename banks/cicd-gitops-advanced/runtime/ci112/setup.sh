#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/nimbus
cat <<'EOF' > /opt/gitops/jenkins/nimbus/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-nim / ci112)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build nimbus' } }
  }
}
EOF
