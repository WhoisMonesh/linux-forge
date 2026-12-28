```bash
mkdir -p /opt/gitops/jenkins/lantern
cat <<'EOF' > /opt/gitops/jenkins/lantern/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-lantern') { steps { sh 'echo build lantern' } }
  }
}
EOF
```
