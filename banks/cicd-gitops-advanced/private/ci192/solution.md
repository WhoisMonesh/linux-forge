```bash
grep -n 'LEGACY_DRIFT_CI192' /opt/gitops/flux/bridge.yaml
sed -i 's|LEGACY_DRIFT_CI192|name: bridge|g' /opt/gitops/flux/bridge.yaml
cat /opt/gitops/flux/bridge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/bridge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
