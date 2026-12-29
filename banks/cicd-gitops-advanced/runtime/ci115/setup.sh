#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/oasis
cat <<'EOF' > /opt/gitops/jenkins/oasis/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-oas / ci115)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build oasis' } }
  }
}
EOF
