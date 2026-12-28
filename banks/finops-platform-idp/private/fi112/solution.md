```bash
grep -n 'LEGACY_DRIFT_FI112' /opt/idp/crossplane/iam.yaml
sed -i 's|LEGACY_DRIFT_FI112|name: iam-db|g' /opt/idp/crossplane/iam.yaml
cat /opt/idp/crossplane/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
