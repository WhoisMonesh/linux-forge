```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/mesh.md
sed -i 's|deprecated_slo_val|Runbook: mesh|g' /opt/sre/runbooks/mesh.md
cat /opt/sre/runbooks/mesh.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/mesh.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
