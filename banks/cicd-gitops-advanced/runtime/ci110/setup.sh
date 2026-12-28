#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/meteor
cat <<'EOF' > /opt/gitops/jenkins/meteor/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-met / ci110)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI110') { steps { sh 'echo build meteor' } }
  }
}
EOF
