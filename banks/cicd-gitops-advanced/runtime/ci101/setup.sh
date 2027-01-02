#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/lantern
cat <<'EOF' > /opt/gitops/jenkins/lantern/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-lan / ci101)
pipeline {
  agent any
  stages {
    stage('legacy_runner_stage') { steps { sh 'echo build lantern' } }
  }
}
EOF
