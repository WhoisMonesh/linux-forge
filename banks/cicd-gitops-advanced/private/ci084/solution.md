```bash
mkdir -p /opt/gitops/jenkins/ember
cat <<'EOF' > /opt/gitops/jenkins/ember/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-ember') { steps { sh 'echo build ember' } }
  }
}
EOF
```
