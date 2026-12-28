```bash
grep -n 'LEGACY_DRIFT_CI221' /opt/gitops/flux/lantern.yaml
sed -i 's|LEGACY_DRIFT_CI221|name: lantern|g' /opt/gitops/flux/lantern.yaml
cat /opt/gitops/flux/lantern.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/lantern.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
