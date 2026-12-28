```bash
mkdir -p /opt/gitops/jenkins/falcon
cat <<'EOF' > /opt/gitops/jenkins/falcon/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-falcon') { steps { sh 'echo build falcon' } }
  }
}
EOF
```
