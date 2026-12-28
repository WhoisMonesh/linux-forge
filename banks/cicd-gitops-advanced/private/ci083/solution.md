```bash
mkdir -p /opt/gitops/jenkins/edge
cat <<'EOF' > /opt/gitops/jenkins/edge/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-edge') { steps { sh 'echo build edge' } }
  }
}
EOF
```
