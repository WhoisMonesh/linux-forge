```bash
mkdir -p /opt/gitops/jenkins/frost
cat <<'EOF' > /opt/gitops/jenkins/frost/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-frost') { steps { sh 'echo build frost' } }
  }
}
EOF
```
