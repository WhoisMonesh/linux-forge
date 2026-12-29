```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/core.md
sed -i 's|deprecated_slo_val|Runbook: core|g' /opt/sre/runbooks/core.md
cat /opt/sre/runbooks/core.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/core.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
