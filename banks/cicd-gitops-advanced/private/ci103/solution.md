```bash
mkdir -p /opt/gitops/jenkins/legacy
cat <<'EOF' > /opt/gitops/jenkins/legacy/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-legacy') { steps { sh 'echo build legacy' } }
  }
}
EOF
```
