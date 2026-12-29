#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/mercury
cat <<'EOF' > /opt/gitops/jenkins/mercury/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-mer / ci108)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build mercury' } }
  }
}
EOF
