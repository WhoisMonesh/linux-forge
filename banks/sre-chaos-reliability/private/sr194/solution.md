```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/auto.md
sed -i 's|deprecated_slo_val|Runbook: auto|g' /opt/sre/runbooks/auto.md
cat /opt/sre/runbooks/auto.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/auto.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
