```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/mesh.md
sed -i 's|deprecated_slo_val|Game Day: mesh|g' /opt/sre/gameday/mesh.md
cat /opt/sre/gameday/mesh.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/mesh.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
