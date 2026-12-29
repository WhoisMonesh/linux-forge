#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/iron
cat <<'EOF' > /opt/gitops/jenkins/iron/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-iro / ci096)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build iron' } }
  }
}
EOF
