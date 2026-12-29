```bash
grep -n 'deprecated_slo_val' /opt/chaos/pod/cron.yaml
sed -i 's|deprecated_slo_val|name: kill-cron|g' /opt/chaos/pod/cron.yaml
cat /opt/chaos/pod/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cron.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
