```bash
mkdir -p /opt/gitops/jenkins/apex
cat <<'EOF' > /opt/gitops/jenkins/apex/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-apex') { steps { sh 'echo build apex' } }
  }
}
EOF
```
