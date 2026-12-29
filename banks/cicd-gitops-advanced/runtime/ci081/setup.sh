#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/drift
cat <<'EOF' > /opt/gitops/jenkins/drift/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-dri / ci081)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build drift' } }
  }
}
EOF
