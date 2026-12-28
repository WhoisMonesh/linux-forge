#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/granite
cat <<'EOF' > /opt/gitops/jenkins/granite/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-gra / ci092)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI092') { steps { sh 'echo build granite' } }
  }
}
EOF
