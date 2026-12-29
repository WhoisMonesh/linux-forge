```bash
grep -n 'deprecated_slo_val' /opt/chaos/pod/data.yaml
sed -i 's|deprecated_slo_val|name: kill-data|g' /opt/chaos/pod/data.yaml
cat /opt/chaos/pod/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/data.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
