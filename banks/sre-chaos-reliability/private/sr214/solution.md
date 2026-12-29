```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/db.md
sed -i 's|deprecated_slo_val|Runbook: db|g' /opt/sre/runbooks/db.md
cat /opt/sre/runbooks/db.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/db.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
