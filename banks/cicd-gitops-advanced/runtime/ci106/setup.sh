#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/matrix
cat <<'EOF' > /opt/gitops/jenkins/matrix/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-mat / ci106)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build matrix' } }
  }
}
EOF
