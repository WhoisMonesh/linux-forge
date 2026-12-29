```bash
grep -n 'deprecated_slo_val' /opt/chaos/pod/cert.yaml
sed -i 's|deprecated_slo_val|name: kill-cert|g' /opt/chaos/pod/cert.yaml
cat /opt/chaos/pod/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cert.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
