```bash
grep -n 'LEGACY_DRIFT_CI190' /opt/gitops/flux/atlas.yaml
sed -i 's|LEGACY_DRIFT_CI190|name: atlas|g' /opt/gitops/flux/atlas.yaml
cat /opt/gitops/flux/atlas.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/atlas.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
