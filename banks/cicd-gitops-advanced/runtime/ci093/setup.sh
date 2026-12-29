#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/harbor
cat <<'EOF' > /opt/gitops/jenkins/harbor/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-har / ci093)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build harbor' } }
  }
}
EOF
