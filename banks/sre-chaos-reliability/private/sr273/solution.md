```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/crm.md
sed -i 's|deprecated_slo_val|Game Day: crm|g' /opt/sre/gameday/crm.md
cat /opt/sre/gameday/crm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/crm.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
