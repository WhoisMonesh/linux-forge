```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/nats-broker/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM nats:2.10-alpine|g' /opt/dockerfiles/nats-broker/Dockerfile
head -n 20 /opt/dockerfiles/nats-broker/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/nats-broker/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
