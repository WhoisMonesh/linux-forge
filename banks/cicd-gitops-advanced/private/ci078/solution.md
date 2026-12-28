```bash
mkdir -p /opt/gitops/jenkins/comet
cat <<'EOF' > /opt/gitops/jenkins/comet/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-comet') { steps { sh 'echo build comet' } }
  }
}
EOF
```
