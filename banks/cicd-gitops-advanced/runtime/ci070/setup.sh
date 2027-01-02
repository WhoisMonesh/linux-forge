#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/atlas
cat <<'EOF' > /opt/gitops/jenkins/atlas/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-atl / ci070)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build atlas' } }
  }
}
EOF
