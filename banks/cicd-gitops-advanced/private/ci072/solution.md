```bash
mkdir -p /opt/gitops/jenkins/bridge
cat <<'EOF' > /opt/gitops/jenkins/bridge/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-bridge') { steps { sh 'echo build bridge' } }
  }
}
EOF
```
