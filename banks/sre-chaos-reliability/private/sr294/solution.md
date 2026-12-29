```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/gw.md
sed -i 's|deprecated_slo_val|Game Day: gw|g' /opt/sre/gameday/gw.md
cat /opt/sre/gameday/gw.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/gw.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
