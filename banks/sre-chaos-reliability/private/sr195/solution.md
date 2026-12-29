```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/bak.md
sed -i 's|deprecated_slo_val|Runbook: bak|g' /opt/sre/runbooks/bak.md
cat /opt/sre/runbooks/bak.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/bak.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
