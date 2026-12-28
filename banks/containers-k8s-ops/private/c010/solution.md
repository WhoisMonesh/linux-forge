```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/fluentbit/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM fluent/fluent-bit:3.1|g' /opt/dockerfiles/fluentbit/Dockerfile
head -n 20 /opt/dockerfiles/fluentbit/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/fluentbit/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
