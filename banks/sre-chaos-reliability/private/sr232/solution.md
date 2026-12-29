```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/gw.md
sed -i 's|deprecated_slo_val|Runbook: gw|g' /opt/sre/runbooks/gw.md
cat /opt/sre/runbooks/gw.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/gw.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
