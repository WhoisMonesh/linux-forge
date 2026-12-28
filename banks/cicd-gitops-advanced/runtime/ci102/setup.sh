#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/lattice
cat <<'EOF' > /opt/gitops/jenkins/lattice/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-lat / ci102)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI102') { steps { sh 'echo build lattice' } }
  }
}
EOF
