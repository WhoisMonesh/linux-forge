```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/map.md
sed -i 's|deprecated_slo_val|Runbook: map|g' /opt/sre/runbooks/map.md
cat /opt/sre/runbooks/map.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/map.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
