```bash
grep -n 'LEGACY_DRIFT_FI100' /opt/idp/crossplane/flag.yaml
sed -i 's|LEGACY_DRIFT_FI100|name: flag-db|g' /opt/idp/crossplane/flag.yaml
cat /opt/idp/crossplane/flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
