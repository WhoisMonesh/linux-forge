#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/horizon
cat <<'EOF' > /opt/gitops/jenkins/horizon/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-hor / ci095)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build horizon' } }
  }
}
EOF
