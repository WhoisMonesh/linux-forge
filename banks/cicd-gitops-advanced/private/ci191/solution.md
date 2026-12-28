```bash
grep -n 'LEGACY_DRIFT_CI191' /opt/gitops/flux/beacon.yaml
sed -i 's|LEGACY_DRIFT_CI191|name: beacon|g' /opt/gitops/flux/beacon.yaml
cat /opt/gitops/flux/beacon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/beacon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
