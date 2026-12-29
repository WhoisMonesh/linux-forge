```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/cert.md
sed -i 's|deprecated_slo_val|Runbook: cert|g' /opt/sre/runbooks/cert.md
cat /opt/sre/runbooks/cert.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cert.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
