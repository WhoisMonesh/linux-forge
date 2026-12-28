```bash
grep -n 'LEGACY_DRIFT_CI208' /opt/gitops/flux/forge.yaml
sed -i 's|LEGACY_DRIFT_CI208|name: forge|g' /opt/gitops/flux/forge.yaml
cat /opt/gitops/flux/forge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/forge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
