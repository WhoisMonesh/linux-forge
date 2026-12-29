```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/flag.md
sed -i 's|deprecated_slo_val|Runbook: flag|g' /opt/sre/runbooks/flag.md
cat /opt/sre/runbooks/flag.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/flag.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
