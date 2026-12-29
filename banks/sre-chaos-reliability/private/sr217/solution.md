```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/edge.md
sed -i 's|deprecated_slo_val|Runbook: edge|g' /opt/sre/runbooks/edge.md
cat /opt/sre/runbooks/edge.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/edge.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
