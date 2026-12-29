```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/gql.md
sed -i 's|deprecated_slo_val|Game Day: gql|g' /opt/sre/gameday/gql.md
cat /opt/sre/gameday/gql.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/gql.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
