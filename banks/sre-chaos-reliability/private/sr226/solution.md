```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/form.md
sed -i 's|deprecated_slo_val|Runbook: form|g' /opt/sre/runbooks/form.md
cat /opt/sre/runbooks/form.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/form.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
