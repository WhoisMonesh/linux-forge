```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/adm.md
sed -i 's|deprecated_slo_val|Game Day: adm|g' /opt/sre/gameday/adm.md
cat /opt/sre/gameday/adm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/adm.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
