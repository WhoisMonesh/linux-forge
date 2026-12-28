```bash
mkdir -p /opt/gitops/jenkins/theta
cat <<'EOF' > /opt/gitops/jenkins/theta/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-theta') { steps { sh 'echo build theta' } }
  }
}
EOF
```
