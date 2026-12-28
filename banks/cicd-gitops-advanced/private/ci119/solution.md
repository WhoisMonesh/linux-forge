```bash
mkdir -p /opt/gitops/jenkins/oxide
cat <<'EOF' > /opt/gitops/jenkins/oxide/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-oxide') { steps { sh 'echo build oxide' } }
  }
}
EOF
```
