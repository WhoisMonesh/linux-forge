```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/crm.md
sed -i 's|deprecated_slo_val|Runbook: crm|g' /opt/sre/runbooks/crm.md
cat /opt/sre/runbooks/crm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/crm.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
