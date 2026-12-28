```bash
mkdir -p /opt/gitops/jenkins/helix
cat <<'EOF' > /opt/gitops/jenkins/helix/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-helix') { steps { sh 'echo build helix' } }
  }
}
EOF
```
