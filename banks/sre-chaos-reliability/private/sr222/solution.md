```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/file.md
sed -i 's|deprecated_slo_val|Runbook: file|g' /opt/sre/runbooks/file.md
cat /opt/sre/runbooks/file.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/file.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
