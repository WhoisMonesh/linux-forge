```bash
mkdir -p /opt/gitops/jenkins/crown
cat <<'EOF' > /opt/gitops/jenkins/crown/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-crown') { steps { sh 'echo build crown' } }
  }
}
EOF
```
