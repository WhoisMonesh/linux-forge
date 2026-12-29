```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/api.md
sed -i 's|deprecated_slo_val|Runbook: api|g' /opt/sre/runbooks/api.md
cat /opt/sre/runbooks/api.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/api.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
