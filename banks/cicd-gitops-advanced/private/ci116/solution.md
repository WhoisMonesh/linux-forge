```bash
mkdir -p /opt/gitops/jenkins/onyx
cat <<'EOF' > /opt/gitops/jenkins/onyx/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-onyx') { steps { sh 'echo build onyx' } }
  }
}
EOF
```
