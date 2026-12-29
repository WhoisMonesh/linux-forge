```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/map.md
sed -i 's|deprecated_slo_val|Game Day: map|g' /opt/sre/gameday/map.md
cat /opt/sre/gameday/map.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/map.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
