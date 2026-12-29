```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/evt.md
sed -i 's|deprecated_slo_val|Runbook: evt|g' /opt/sre/runbooks/evt.md
cat /opt/sre/runbooks/evt.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/evt.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
