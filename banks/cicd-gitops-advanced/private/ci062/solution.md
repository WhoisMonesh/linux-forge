```bash
mkdir -p /opt/gitops/jenkins/beta
cat <<'EOF' > /opt/gitops/jenkins/beta/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-beta') { steps { sh 'echo build beta' } }
  }
}
EOF
```
