```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/prom-custom/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM prom/prometheus:v2.54.0|g' /opt/dockerfiles/prom-custom/Dockerfile
head -n 20 /opt/dockerfiles/prom-custom/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/prom-custom/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
