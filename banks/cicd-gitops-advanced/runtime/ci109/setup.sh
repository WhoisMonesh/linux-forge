#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/mesh
cat <<'EOF' > /opt/gitops/jenkins/mesh/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-mes / ci109)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI109') { steps { sh 'echo build mesh' } }
  }
}
EOF
