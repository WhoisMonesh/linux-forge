#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/core
cat <<'EOF' > /opt/gitops/jenkins/core/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-cor / ci079)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build core' } }
  }
}
EOF
