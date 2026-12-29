#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/crown
cat <<'EOF' > /opt/gitops/jenkins/crown/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-cro / ci080)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build crown' } }
  }
}
EOF
