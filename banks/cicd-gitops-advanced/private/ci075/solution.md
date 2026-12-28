```bash
mkdir -p /opt/gitops/jenkins/cipher
cat <<'EOF' > /opt/gitops/jenkins/cipher/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-cipher') { steps { sh 'echo build cipher' } }
  }
}
EOF
```
