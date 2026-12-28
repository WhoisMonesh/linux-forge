#!/usr/bin/env bash
mkdir -p /opt/gitops/jenkins/nexus
cat <<'EOF' > /opt/gitops/jenkins/nexus/Jenkinsfile
// Declarative Jenkins CI/CD pipeline (jenkinsfile-pipeline-for-nex / ci111)
pipeline {
  agent any
  stages {
    stage('LEGACY_DRIFT_CI111') { steps { sh 'echo build nexus' } }
  }
}
EOF
