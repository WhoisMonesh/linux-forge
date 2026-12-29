```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/blob.md
sed -i 's|deprecated_slo_val|Runbook: blob|g' /opt/sre/runbooks/blob.md
cat /opt/sre/runbooks/blob.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/blob.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
