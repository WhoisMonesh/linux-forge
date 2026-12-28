```bash
mkdir -p /opt/gitops/jenkins/kernel
cat <<'EOF' > /opt/gitops/jenkins/kernel/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-kernel') { steps { sh 'echo build kernel' } }
  }
}
EOF
```
