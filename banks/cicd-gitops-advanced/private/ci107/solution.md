```bash
mkdir -p /opt/gitops/jenkins/meadow
cat <<'EOF' > /opt/gitops/jenkins/meadow/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-meadow') { steps { sh 'echo build meadow' } }
  }
}
EOF
```
