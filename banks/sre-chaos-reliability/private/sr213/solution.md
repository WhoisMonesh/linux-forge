```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/data.md
sed -i 's|deprecated_slo_val|Runbook: data|g' /opt/sre/runbooks/data.md
cat /opt/sre/runbooks/data.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/data.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
