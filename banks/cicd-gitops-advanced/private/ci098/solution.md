```bash
mkdir -p /opt/gitops/jenkins/jet
cat <<'EOF' > /opt/gitops/jenkins/jet/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-jet') { steps { sh 'echo build jet' } }
  }
}
EOF
```
