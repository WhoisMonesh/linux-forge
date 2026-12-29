#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/theta
cat <<'EOF' > /opt/gitops/jenkins/theta/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-the / ci067)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build theta' } }
  }
}
EOF
