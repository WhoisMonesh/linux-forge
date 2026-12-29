```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/cli.md
sed -i 's|deprecated_slo_val|Runbook: cli|g' /opt/sre/runbooks/cli.md
cat /opt/sre/runbooks/cli.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cli.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
