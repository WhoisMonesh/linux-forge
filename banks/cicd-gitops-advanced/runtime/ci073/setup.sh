#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/carbon
cat <<'EOF' > /opt/gitops/jenkins/carbon/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-car / ci073)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build carbon' } }
  }
}
EOF
