```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/key.md
sed -i 's|deprecated_slo_val|Runbook: key|g' /opt/sre/runbooks/key.md
cat /opt/sre/runbooks/key.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/key.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
