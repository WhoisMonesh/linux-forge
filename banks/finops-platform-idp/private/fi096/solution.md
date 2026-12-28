```bash
grep -n 'LEGACY_DRIFT_FI096' /opt/idp/crossplane/exp.yaml
sed -i 's|LEGACY_DRIFT_FI096|name: exp-db|g' /opt/idp/crossplane/exp.yaml
cat /opt/idp/crossplane/exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/exp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
