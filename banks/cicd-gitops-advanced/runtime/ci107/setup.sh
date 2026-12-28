#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/meadow
cat <<'EOF' > /opt/gitops/jenkins/meadow/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-mea / ci107)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI107') { steps { sh 'echo build meadow' } }
  }
}
EOF
