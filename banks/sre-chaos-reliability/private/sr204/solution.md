```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/cdn.md
sed -i 's|deprecated_slo_val|Runbook: cdn|g' /opt/sre/runbooks/cdn.md
cat /opt/sre/runbooks/cdn.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cdn.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
