```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/hook.md
sed -i 's|deprecated_slo_val|Game Day: hook|g' /opt/sre/gameday/hook.md
cat /opt/sre/gameday/hook.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/hook.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
