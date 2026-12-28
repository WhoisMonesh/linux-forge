```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/ubuntu-ci/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM ubuntu:24.04|g' /opt/dockerfiles/ubuntu-ci/Dockerfile
head -n 20 /opt/dockerfiles/ubuntu-ci/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/ubuntu-ci/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
