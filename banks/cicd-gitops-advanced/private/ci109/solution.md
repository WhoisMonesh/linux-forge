```bash
mkdir -p /opt/gitops/jenkins/mesh
cat <<'EOF' > /opt/gitops/jenkins/mesh/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-mesh') { steps { sh 'echo build mesh' } }
  }
}
EOF
```
