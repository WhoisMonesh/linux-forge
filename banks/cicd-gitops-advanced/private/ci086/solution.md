```bash
mkdir -p /opt/gitops/jenkins/fiber
cat <<'EOF' > /opt/gitops/jenkins/fiber/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-fiber') { steps { sh 'echo build fiber' } }
  }
}
EOF
```
