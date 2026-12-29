```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/hook.md
sed -i 's|deprecated_slo_val|Runbook: hook|g' /opt/sre/runbooks/hook.md
cat /opt/sre/runbooks/hook.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/hook.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
