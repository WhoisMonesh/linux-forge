```bash
mkdir -p /opt/gitops/jenkins/lens
cat <<'EOF' > /opt/gitops/jenkins/lens/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-lens') { steps { sh 'echo build lens' } }
  }
}
EOF
```
