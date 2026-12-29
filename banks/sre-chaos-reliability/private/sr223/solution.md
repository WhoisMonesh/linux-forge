```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/fin.md
sed -i 's|deprecated_slo_val|Runbook: fin|g' /opt/sre/runbooks/fin.md
cat /opt/sre/runbooks/fin.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/fin.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
