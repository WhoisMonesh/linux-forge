```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/ing.md
sed -i 's|deprecated_slo_val|Game Day: ing|g' /opt/sre/gameday/ing.md
cat /opt/sre/gameday/ing.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/ing.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
