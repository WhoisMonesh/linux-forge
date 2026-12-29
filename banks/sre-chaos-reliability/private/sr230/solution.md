```bash
grep -n 'deprecated_slo_val' /opt/sre/runbooks/gql.md
sed -i 's|deprecated_slo_val|Runbook: gql|g' /opt/sre/runbooks/gql.md
cat /opt/sre/runbooks/gql.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/gql.md` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
