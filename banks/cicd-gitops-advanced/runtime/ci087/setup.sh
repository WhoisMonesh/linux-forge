#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/flare
cat <<'EOF' > /opt/gitops/jenkins/flare/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-fla / ci087)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI087') { steps { sh 'echo build flare' } }
  }
}
EOF
