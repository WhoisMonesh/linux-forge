```bash
mkdir -p /opt/gitops/jenkins/glide
cat <<'EOF' > /opt/gitops/jenkins/glide/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-glide') { steps { sh 'echo build glide' } }
  }
}
EOF
```
