```bash
mkdir -p /opt/gitops/jenkins/nexus
cat <<'EOF' > /opt/gitops/jenkins/nexus/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-nexus') { steps { sh 'echo build nexus' } }
  }
}
EOF
```
