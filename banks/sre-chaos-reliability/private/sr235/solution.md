```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/hr.md
sed -i 's|deprecated_slo_val|Runbook: hr|g' /opt/sre/runbooks/hr.md
cat /opt/sre/runbooks/hr.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/hr.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
