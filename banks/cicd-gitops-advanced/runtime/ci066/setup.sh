#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/zeta
cat <<'EOF' > /opt/gitops/jenkins/zeta/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-zet / ci066)
pipeline {
  agent any
  stages {
    stage('deprecated_ci_target') { steps { sh 'echo build zeta' } }
  }
}
EOF
