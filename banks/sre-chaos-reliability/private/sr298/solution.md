```bash
grep -n 'deprecated_slo_val' /opt/sre/gameday/iam.md
sed -i 's|deprecated_slo_val|Game Day: iam|g' /opt/sre/gameday/iam.md
cat /opt/sre/gameday/iam.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/iam.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
