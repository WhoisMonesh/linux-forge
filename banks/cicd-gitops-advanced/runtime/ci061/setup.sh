#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/alpha
cat <<'EOF' > /opt/gitops/jenkins/alpha/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-alp / ci061)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build alpha' } }
  }
}
EOF
