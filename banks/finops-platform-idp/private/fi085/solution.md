```bash
grep -n 'LEGACY_DRIFT_FI085' /opt/idp/crossplane/cms.yaml
sed -i 's|LEGACY_DRIFT_FI085|name: cms-db|g' /opt/idp/crossplane/cms.yaml
cat /opt/idp/crossplane/cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
