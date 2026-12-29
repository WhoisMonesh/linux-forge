```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/ha.md
sed -i 's|deprecated_slo_val|Runbook: ha|g' /opt/sre/runbooks/ha.md
cat /opt/sre/runbooks/ha.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/ha.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
