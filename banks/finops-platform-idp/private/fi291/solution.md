```bash
grep -n 'LEGACY_DRIFT_FI291' /opt/idp/finops/git.yaml
sed -i 's|LEGACY_DRIFT_FI291|team: git|g' /opt/idp/finops/git.yaml
cat /opt/idp/finops/git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
