#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/delta
cat <<'EOF' > /opt/gitops/jenkins/delta/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-del / ci064)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build delta' } }
  }
}
EOF
