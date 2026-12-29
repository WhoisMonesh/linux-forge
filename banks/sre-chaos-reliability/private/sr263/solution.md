```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/cache.md
sed -i 's|deprecated_slo_val|Game Day: cache|g' /opt/sre/gameday/cache.md
cat /opt/sre/gameday/cache.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cache.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
