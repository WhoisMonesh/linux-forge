#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/node
cat <<'EOF' > /opt/gitops/jenkins/node/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-nod / ci113)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build node' } }
  }
}
EOF
