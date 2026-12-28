```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/memcached/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM memcached:1.6-alpine|g' /opt/dockerfiles/memcached/Dockerfile
head -n 20 /opt/dockerfiles/memcached/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/memcached/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
