```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/etl.md
sed -i 's|deprecated_slo_val|Runbook: etl|g' /opt/sre/runbooks/etl.md
cat /opt/sre/runbooks/etl.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/etl.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
