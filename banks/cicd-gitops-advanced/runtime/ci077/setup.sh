#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/cobalt
cat <<'EOF' > /opt/gitops/jenkins/cobalt/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-cob / ci077)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build cobalt' } }
  }
}
EOF
