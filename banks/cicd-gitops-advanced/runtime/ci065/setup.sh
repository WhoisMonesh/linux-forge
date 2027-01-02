#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/epsilon
cat <<'EOF' > /opt/gitops/jenkins/epsilon/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-eps / ci065)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build epsilon' } }
  }
}
EOF
