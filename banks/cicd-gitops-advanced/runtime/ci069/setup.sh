#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/apex
cat <<'EOF' > /opt/gitops/jenkins/apex/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ape / ci069)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build apex' } }
  }
}
EOF
