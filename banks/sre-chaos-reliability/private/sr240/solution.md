```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/inv.md
sed -i 's|deprecated_slo_val|Runbook: inv|g' /opt/sre/runbooks/inv.md
cat /opt/sre/runbooks/inv.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/inv.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
