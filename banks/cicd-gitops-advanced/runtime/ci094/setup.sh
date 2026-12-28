#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/helix
cat <<'EOF' > /opt/gitops/jenkins/helix/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-hel / ci094)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI094') { steps { sh 'echo build helix' } }
  }
}
EOF
