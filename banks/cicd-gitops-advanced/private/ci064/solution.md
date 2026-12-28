```bash
mkdir -p /opt/gitops/jenkins/delta
cat <<'EOF' > /opt/gitops/jenkins/delta/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-delta') { steps { sh 'echo build delta' } }
  }
}
EOF
```
