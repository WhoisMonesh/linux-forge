```bash
mkdir -p /opt/gitops/jenkins/gamma
cat <<'EOF' > /opt/gitops/jenkins/gamma/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-gamma') { steps { sh 'echo build gamma' } }
  }
}
EOF
```
