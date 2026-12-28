```bash
mkdir -p /opt/gitops/jenkins/omega
cat <<'EOF' > /opt/gitops/jenkins/omega/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-omega') { steps { sh 'echo build omega' } }
  }
}
EOF
```
