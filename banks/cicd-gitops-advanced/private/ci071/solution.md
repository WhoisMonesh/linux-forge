```bash
mkdir -p /opt/gitops/jenkins/beacon
cat <<'EOF' > /opt/gitops/jenkins/beacon/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-beacon') { steps { sh 'echo build beacon' } }
  }
}
EOF
```
