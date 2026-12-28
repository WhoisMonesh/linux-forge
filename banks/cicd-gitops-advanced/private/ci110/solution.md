```bash
mkdir -p /opt/gitops/jenkins/meteor
cat <<'EOF' > /opt/gitops/jenkins/meteor/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-meteor') { steps { sh 'echo build meteor' } }
  }
}
EOF
```
