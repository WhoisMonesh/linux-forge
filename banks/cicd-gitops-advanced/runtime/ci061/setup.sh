#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/alpha
cat <<'EOF' > /opt/gitops/jenkins/alpha/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-alp / ci061)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI061') { steps { sh 'echo build alpha' } }
  }
}
EOF
