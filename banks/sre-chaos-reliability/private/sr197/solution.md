```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/bill.md
sed -i 's|deprecated_slo_val|Runbook: bill|g' /opt/sre/runbooks/bill.md
cat /opt/sre/runbooks/bill.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/bill.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
