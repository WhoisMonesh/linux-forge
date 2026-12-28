```bash
mkdir -p /opt/gitops/jenkins/iron
cat <<'EOF' > /opt/gitops/jenkins/iron/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-iron') { steps { sh 'echo build iron' } }
  }
}
EOF
```
