```bash
grep -n 'LEGACY_DRIFT_SR230' /opt/sre/runbooks/gql.md
sed -i 's|LEGACY_DRIFT_SR230|Runbook: gql|g' /opt/sre/runbooks/gql.md
cat /opt/sre/runbooks/gql.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/gql.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
