```bash
mkdir -p /opt/gitops/jenkins/atlas
cat <<'EOF' > /opt/gitops/jenkins/atlas/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-atlas') { steps { sh 'echo build atlas' } }
  }
}
EOF
```
