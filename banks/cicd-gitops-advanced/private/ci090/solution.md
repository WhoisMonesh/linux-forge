```bash
mkdir -p /opt/gitops/jenkins/fusion
cat <<'EOF' > /opt/gitops/jenkins/fusion/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-fusion') { steps { sh 'echo build fusion' } }
  }
}
EOF
```
