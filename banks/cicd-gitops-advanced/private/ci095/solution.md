```bash
mkdir -p /opt/gitops/jenkins/horizon
cat <<'EOF' > /opt/gitops/jenkins/horizon/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-horizon') { steps { sh 'echo build horizon' } }
  }
}
EOF
```
