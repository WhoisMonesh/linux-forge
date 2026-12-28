#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/kernel
cat <<'EOF' > /opt/gitops/jenkins/kernel/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-ker / ci099)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI099') { steps { sh 'echo build kernel' } }
  }
}
EOF
