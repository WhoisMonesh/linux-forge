#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/forge
cat <<'EOF' > /opt/gitops/jenkins/forge/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-for / ci088)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build forge' } }
  }
}
EOF
