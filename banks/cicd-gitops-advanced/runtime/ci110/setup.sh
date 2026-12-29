#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/meteor
cat <<'EOF' > /opt/gitops/jenkins/meteor/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-met / ci110)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build meteor' } }
  }
}
EOF
