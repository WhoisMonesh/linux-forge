#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/jet
cat <<'EOF' > /opt/gitops/jenkins/jet/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-jet / ci098)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build jet' } }
  }
}
EOF
