```bash
mkdir -p /opt/gitops/jenkins/peak
cat <<'EOF' > /opt/gitops/jenkins/peak/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-peak') { steps { sh 'echo build peak' } }
  }
}
EOF
```
