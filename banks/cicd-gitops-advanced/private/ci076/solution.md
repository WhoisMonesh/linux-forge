```bash
mkdir -p /opt/gitops/jenkins/cloud
cat <<'EOF' > /opt/gitops/jenkins/cloud/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-cloud') { steps { sh 'echo build cloud' } }
  }
}
EOF
```
