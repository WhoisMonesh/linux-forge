```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/meta.md
sed -i 's|deprecated_slo_val|Runbook: meta|g' /opt/sre/runbooks/meta.md
cat /opt/sre/runbooks/meta.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/meta.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
