```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/ruby-worker/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM ruby:3.3-alpine|g' /opt/dockerfiles/ruby-worker/Dockerfile
head -n 20 /opt/dockerfiles/ruby-worker/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/ruby-worker/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
