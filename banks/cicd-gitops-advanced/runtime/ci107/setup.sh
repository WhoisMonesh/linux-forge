#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/meadow
cat <<'EOF' > /opt/gitops/jenkins/meadow/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-mea / ci107)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build meadow' } }
  }
}
EOF
