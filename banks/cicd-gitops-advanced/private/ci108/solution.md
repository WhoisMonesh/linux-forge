```bash
mkdir -p /opt/gitops/jenkins/mercury
cat <<'EOF' > /opt/gitops/jenkins/mercury/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-mercury') { steps { sh 'echo build mercury' } }
  }
}
EOF
```
