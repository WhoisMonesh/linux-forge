#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/cobalt
cat <<'EOF' > /opt/gitops/jenkins/cobalt/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-cob / ci077)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI077') { steps { sh 'echo build cobalt' } }
  }
}
EOF
