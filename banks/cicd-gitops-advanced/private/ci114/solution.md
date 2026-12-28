```bash
mkdir -p /opt/gitops/jenkins/nova
cat <<'EOF' > /opt/gitops/jenkins/nova/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-nova') { steps { sh 'echo build nova' } }
  }
}
EOF
```
