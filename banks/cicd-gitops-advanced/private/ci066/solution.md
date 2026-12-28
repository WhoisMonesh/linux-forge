```bash
mkdir -p /opt/gitops/jenkins/zeta
cat <<'EOF' > /opt/gitops/jenkins/zeta/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-zeta') { steps { sh 'echo build zeta' } }
  }
}
EOF
```
