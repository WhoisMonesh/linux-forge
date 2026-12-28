```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/vector-log/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM timberio/vector:0.41|g' /opt/dockerfiles/vector-log/Dockerfile
head -n 20 /opt/dockerfiles/vector-log/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/vector-log/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
