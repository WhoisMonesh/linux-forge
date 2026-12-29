```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/calc.md
sed -i 's|deprecated_slo_val|Runbook: calc|g' /opt/sre/runbooks/calc.md
cat /opt/sre/runbooks/calc.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/calc.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
