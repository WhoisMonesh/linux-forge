#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/jade
cat <<'EOF' > /opt/gitops/jenkins/jade/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-jad / ci097)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI097') { steps { sh 'echo build jade' } }
  }
}
EOF
