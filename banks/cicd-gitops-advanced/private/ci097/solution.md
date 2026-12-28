```bash
mkdir -p /opt/gitops/jenkins/jade
cat <<'EOF' > /opt/gitops/jenkins/jade/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-jade') { steps { sh 'echo build jade' } }
  }
}
EOF
```
