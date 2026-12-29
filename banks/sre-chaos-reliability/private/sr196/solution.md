```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/batch.md
sed -i 's|deprecated_slo_val|Runbook: batch|g' /opt/sre/runbooks/batch.md
cat /opt/sre/runbooks/batch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/batch.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
