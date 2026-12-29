```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/boot.md
sed -i 's|deprecated_slo_val|Runbook: boot|g' /opt/sre/runbooks/boot.md
cat /opt/sre/runbooks/boot.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/boot.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
