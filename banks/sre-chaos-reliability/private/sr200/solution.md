```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/bus.md
sed -i 's|deprecated_slo_val|Runbook: bus|g' /opt/sre/runbooks/bus.md
cat /opt/sre/runbooks/bus.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/bus.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
