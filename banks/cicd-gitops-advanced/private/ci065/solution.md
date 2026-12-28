```bash
mkdir -p /opt/gitops/jenkins/epsilon
cat <<'EOF' > /opt/gitops/jenkins/epsilon/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-epsilon') { steps { sh 'echo build epsilon' } }
  }
}
EOF
```
