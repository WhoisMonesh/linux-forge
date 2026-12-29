```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/exp.md
sed -i 's|deprecated_slo_val|Runbook: exp|g' /opt/sre/runbooks/exp.md
cat /opt/sre/runbooks/exp.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/exp.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
