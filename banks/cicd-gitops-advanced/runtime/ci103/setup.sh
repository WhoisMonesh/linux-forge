#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/legacy
cat <<'EOF' > /opt/gitops/jenkins/legacy/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-leg / ci103)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build legacy' } }
  }
}
EOF
