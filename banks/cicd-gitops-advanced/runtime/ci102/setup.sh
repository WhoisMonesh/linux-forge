#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/lattice
cat <<'EOF' > /opt/gitops/jenkins/lattice/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-lat / ci102)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build lattice' } }
  }
}
EOF
