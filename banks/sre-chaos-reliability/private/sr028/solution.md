```bash
grep -n 'deprecated_slo_val' /opt/chaos/pod/db.yaml
sed -i 's|deprecated_slo_val|name: kill-db|g' /opt/chaos/pod/db.yaml
cat /opt/chaos/pod/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/db.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
