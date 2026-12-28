```bash
mkdir -p /opt/gitops/jenkins/kite
cat <<'EOF' > /opt/gitops/jenkins/kite/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-kite') { steps { sh 'echo build kite' } }
  }
}
EOF
```
