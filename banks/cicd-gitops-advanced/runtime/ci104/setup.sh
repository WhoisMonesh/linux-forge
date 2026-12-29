#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/lens
cat <<'EOF' > /opt/gitops/jenkins/lens/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-len / ci104)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build lens' } }
  }
}
EOF
