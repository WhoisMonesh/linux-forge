```bash
mkdir -p /opt/gitops/jenkins/granite
cat <<'EOF' > /opt/gitops/jenkins/granite/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-granite') { steps { sh 'echo build granite' } }
  }
}
EOF
```
