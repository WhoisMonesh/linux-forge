```bash
mkdir -p /opt/gitops/jenkins/harbor
cat <<'EOF' > /opt/gitops/jenkins/harbor/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-harbor') { steps { sh 'echo build harbor' } }
  }
}
EOF
```
