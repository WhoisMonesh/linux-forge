```bash
grep -n 'LEGACY_DRIFT_FI095' /opt/idp/crossplane/evt.yaml
sed -i 's|LEGACY_DRIFT_FI095|name: evt-db|g' /opt/idp/crossplane/evt.yaml
cat /opt/idp/crossplane/evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/evt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
