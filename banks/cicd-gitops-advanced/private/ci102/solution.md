```bash
mkdir -p /opt/gitops/jenkins/lattice
cat <<'EOF' > /opt/gitops/jenkins/lattice/Jenkinsfile
pipeline {
  agent any
  stages {
    stage('Build-lattice') { steps { sh 'echo build lattice' } }
  }
}
EOF
```
