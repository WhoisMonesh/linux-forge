```bash
grep -n 'deprecated_slo_val' /opt/chaos/pod/adm.yaml
sed -i 's|deprecated_slo_val|name: kill-adm|g' /opt/chaos/pod/adm.yaml
cat /opt/chaos/pod/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/adm.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
