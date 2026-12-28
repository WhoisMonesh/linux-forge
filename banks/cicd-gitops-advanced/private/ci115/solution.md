```bash
mkdir -p /opt/gitops/jenkins/oasis
cat <<'EOF' > /opt/gitops/jenkins/oasis/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-oasis') { steps { sh 'echo build oasis' } }
  }
}
EOF
```
