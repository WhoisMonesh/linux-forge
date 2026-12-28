```bash
mkdir -p /opt/gitops/jenkins/drift
cat <<'EOF' > /opt/gitops/jenkins/drift/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-drift') { steps { sh 'echo build drift' } }
  }
}
EOF
```
