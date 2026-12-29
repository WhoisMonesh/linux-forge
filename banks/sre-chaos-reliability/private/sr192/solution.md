```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/arch.md
sed -i 's|deprecated_slo_val|Runbook: arch|g' /opt/sre/runbooks/arch.md
cat /opt/sre/runbooks/arch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/arch.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
