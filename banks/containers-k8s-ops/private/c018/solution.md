```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/envoy-proxy/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM envoyproxy/envoy:v1.31|g' /opt/dockerfiles/envoy-proxy/Dockerfile
head -n 20 /opt/dockerfiles/envoy-proxy/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/envoy-proxy/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
