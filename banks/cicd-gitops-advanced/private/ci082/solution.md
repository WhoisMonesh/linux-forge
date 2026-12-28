```bash
mkdir -p /opt/gitops/jenkins/echo
cat <<'EOF' > /opt/gitops/jenkins/echo/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-echo') { steps { sh 'echo build echo' } }
  }
}
EOF
```
