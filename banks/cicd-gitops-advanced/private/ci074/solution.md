```bash
mkdir -p /opt/gitops/jenkins/cedar
cat <<'EOF' > /opt/gitops/jenkins/cedar/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-cedar') { steps { sh 'echo build cedar' } }
  }
}
EOF
```
