```bash
mkdir -p /opt/gitops/jenkins/carbon
cat <<'EOF' > /opt/gitops/jenkins/carbon/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-carbon') { steps { sh 'echo build carbon' } }
  }
}
EOF
```
