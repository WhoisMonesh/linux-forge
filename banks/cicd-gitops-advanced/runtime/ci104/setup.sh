#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/lens
cat <<'EOF' > /opt/gitops/jenkins/lens/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-len / ci104)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI104') { steps { sh 'echo build lens' } }
  }
}
EOF
