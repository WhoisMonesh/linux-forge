```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/adm.md
sed -i 's|deprecated_slo_val|Runbook: adm|g' /opt/sre/runbooks/adm.md
cat /opt/sre/runbooks/adm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/adm.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
