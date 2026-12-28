```bash
mkdir -p /opt/gitops/jenkins/lunar
cat <<'EOF' > /opt/gitops/jenkins/lunar/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-lunar') { steps { sh 'echo build lunar' } }
  }
}
EOF
```
