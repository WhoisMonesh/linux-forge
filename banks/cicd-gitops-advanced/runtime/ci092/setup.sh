#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/granite
cat <<'EOF' > /opt/gitops/jenkins/granite/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-gra / ci092)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build granite' } }
  }
}
EOF
