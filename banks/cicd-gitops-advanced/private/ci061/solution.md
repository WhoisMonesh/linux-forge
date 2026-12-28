```bash
mkdir -p /opt/gitops/jenkins/alpha
cat <<'EOF' > /opt/gitops/jenkins/alpha/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-alpha') { steps { sh 'echo build alpha' } }
  }
}
EOF
```
