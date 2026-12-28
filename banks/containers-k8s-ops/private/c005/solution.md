```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/java-svc/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM eclipse-temurin:21-jre-alpine|g' /opt/dockerfiles/java-svc/Dockerfile
head -n 20 /opt/dockerfiles/java-svc/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/java-svc/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
