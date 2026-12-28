```bash
mkdir -p /opt/gitops/jenkins/flare
cat <<'EOF' > /opt/gitops/jenkins/flare/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-flare') { steps { sh 'echo build flare' } }
  }
}
EOF
```
