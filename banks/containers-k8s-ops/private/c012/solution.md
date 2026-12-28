```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/grafana-custom/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM grafana/grafana:11.2.0|g' /opt/dockerfiles/grafana-custom/Dockerfile
head -n 20 /opt/dockerfiles/grafana-custom/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/grafana-custom/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
