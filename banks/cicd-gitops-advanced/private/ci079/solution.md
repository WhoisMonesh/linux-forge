```bash
mkdir -p /opt/gitops/jenkins/core
cat <<'EOF' > /opt/gitops/jenkins/core/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-core') { steps { sh 'echo build core' } }
  }
}
EOF
```
