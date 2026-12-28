#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/beta
cat <<'EOF' > /opt/gitops/jenkins/beta/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-bet / ci062)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI062') { steps { sh 'echo build beta' } }
  }
}
EOF
