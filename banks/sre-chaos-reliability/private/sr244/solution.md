```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/log.md
sed -i 's|deprecated_slo_val|Runbook: log|g' /opt/sre/runbooks/log.md
cat /opt/sre/runbooks/log.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/log.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
