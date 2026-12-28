```bash
mkdir -p /opt/gitops/jenkins/origin
cat <<'EOF' > /opt/gitops/jenkins/origin/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-origin') { steps { sh 'echo build origin' } }
  }
}
EOF
```
