```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/busybox-init/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM busybox:1.37|g' /opt/dockerfiles/busybox-init/Dockerfile
head -n 20 /opt/dockerfiles/busybox-init/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/busybox-init/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
