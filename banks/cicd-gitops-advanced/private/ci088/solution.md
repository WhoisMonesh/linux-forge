```bash
mkdir -p /opt/gitops/jenkins/forge
cat <<'EOF' > /opt/gitops/jenkins/forge/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-forge') { steps { sh 'echo build forge' } }
  }
}
EOF
```
