#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/harbor
cat <<'EOF' > /opt/gitops/jenkins/harbor/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-har / ci093)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build harbor' } }
  }
}
EOF
