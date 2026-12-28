```bash
mkdir -p /opt/gitops/jenkins/nimbus
cat <<'EOF' > /opt/gitops/jenkins/nimbus/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-nimbus') { steps { sh 'echo build nimbus' } }
  }
}
EOF
```
