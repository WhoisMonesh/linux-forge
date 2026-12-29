#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/flare
cat <<'EOF' > /opt/gitops/jenkins/flare/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-fla / ci087)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build flare' } }
  }
}
EOF
