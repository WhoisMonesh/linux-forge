```bash
mkdir -p /opt/gitops/jenkins/cobalt
cat <<'EOF' > /opt/gitops/jenkins/cobalt/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-cobalt') { steps { sh 'echo build cobalt' } }
  }
}
EOF
```
