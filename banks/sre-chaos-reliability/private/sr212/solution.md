```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/cron.md
sed -i 's|deprecated_slo_val|Runbook: cron|g' /opt/sre/runbooks/cron.md
cat /opt/sre/runbooks/cron.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cron.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
