```bash
grep -n 'LEGACY_DRIFT_FI063' /opt/idp/crossplane/acct.yaml
sed -i 's|LEGACY_DRIFT_FI063|name: acct-db|g' /opt/idp/crossplane/acct.yaml
cat /opt/idp/crossplane/acct.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/acct.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
