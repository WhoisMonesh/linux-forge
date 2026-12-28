```bash
grep -n 'LEGACY_DRIFT_FI101' /opt/idp/crossplane/flow.yaml
sed -i 's|LEGACY_DRIFT_FI101|name: flow-db|g' /opt/idp/crossplane/flow.yaml
cat /opt/idp/crossplane/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
