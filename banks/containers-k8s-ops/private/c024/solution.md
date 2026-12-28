```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/minio-obj/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM minio/minio:latest|g' /opt/dockerfiles/minio-obj/Dockerfile
head -n 20 /opt/dockerfiles/minio-obj/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/minio-obj/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
