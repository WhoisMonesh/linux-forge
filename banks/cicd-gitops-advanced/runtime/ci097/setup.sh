#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/jade
cat <<'EOF' > /opt/gitops/jenkins/jade/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-jad / ci097)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build jade' } }
  }
}
EOF
