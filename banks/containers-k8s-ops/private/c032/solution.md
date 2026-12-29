```bash
grep -n 'deprecated_k8s_val' /opt/compose/elastic-kibana/docker-compose.yml
sed -i 's|deprecated_k8s_val|elastic-kibana:|g' /opt/compose/elastic-kibana/docker-compose.yml
cat /opt/compose/elastic-kibana/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/elastic-kibana/docker-compose.yml` contained a drifted/misconfigured value (`deprecated_k8s_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
