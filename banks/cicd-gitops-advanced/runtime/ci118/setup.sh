#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/origin
cat <<'EOF' > /opt/gitops/jenkins/origin/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ori / ci118)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build origin' } }
  }
}
EOF
