```bash
mkdir -p /opt/gitops/jenkins/orbit
cat <<'EOF' > /opt/gitops/jenkins/orbit/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-orbit') { steps { sh 'echo build orbit' } }
  }
}
EOF
```
