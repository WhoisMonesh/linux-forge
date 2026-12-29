```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/app.md
sed -i 's|deprecated_slo_val|Runbook: app|g' /opt/sre/runbooks/app.md
cat /opt/sre/runbooks/app.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/app.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
