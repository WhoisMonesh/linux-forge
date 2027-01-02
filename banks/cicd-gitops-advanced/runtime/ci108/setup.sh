#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/mercury
cat <<'EOF' > /opt/gitops/jenkins/mercury/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-mer / ci108)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build mercury' } }
  }
}
EOF
