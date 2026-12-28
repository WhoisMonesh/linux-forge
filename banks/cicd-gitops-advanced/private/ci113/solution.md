```bash
mkdir -p /opt/gitops/jenkins/node
cat <<'EOF' > /opt/gitops/jenkins/node/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-node') { steps { sh 'echo build node' } }
  }
}
EOF
```
