```bash
grep -n 'LEGACY_DRIFT_FI076' /opt/idp/crossplane/bus.yaml
sed -i 's|LEGACY_DRIFT_FI076|name: bus-db|g' /opt/idp/crossplane/bus.yaml
cat /opt/idp/crossplane/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
