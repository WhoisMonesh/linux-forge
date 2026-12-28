```bash
mkdir -p /opt/gitops/jenkins/matrix
cat <<'EOF' > /opt/gitops/jenkins/matrix/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-matrix') { steps { sh 'echo build matrix' } }
  }
}
EOF
```
