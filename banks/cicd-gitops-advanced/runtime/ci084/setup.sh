#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/ember
cat <<'EOF' > /opt/gitops/jenkins/ember/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-emb / ci084)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI084') { steps { sh 'echo build ember' } }
  }
}
EOF
