```bash
grep -n 'LEGACY_DRIFT_CI231' /opt/gitops/flux/nexus.yaml
sed -i 's|LEGACY_DRIFT_CI231|name: nexus|g' /opt/gitops/flux/nexus.yaml
cat /opt/gitops/flux/nexus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/nexus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
