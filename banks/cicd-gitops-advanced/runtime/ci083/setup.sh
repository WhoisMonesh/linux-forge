#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/edge
cat <<'EOF' > /opt/gitops/jenkins/edge/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-edg / ci083)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build edge' } }
  }
}
EOF
