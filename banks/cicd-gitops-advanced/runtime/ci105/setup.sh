#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/lunar
cat <<'EOF' > /opt/gitops/jenkins/lunar/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-lun / ci105)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI105') { steps { sh 'echo build lunar' } }
  }
}
EOF
