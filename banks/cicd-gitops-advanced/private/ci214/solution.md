```bash
grep -n 'LEGACY_DRIFT_CI214' /opt/gitops/flux/helix.yaml
sed -i 's|LEGACY_DRIFT_CI214|name: helix|g' /opt/gitops/flux/helix.yaml
cat /opt/gitops/flux/helix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/helix.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
