```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/alert.md
sed -i 's|deprecated_slo_val|Game Day: alert|g' /opt/sre/gameday/alert.md
cat /opt/sre/gameday/alert.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/alert.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
