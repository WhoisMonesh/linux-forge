```bash
grep -n 'LEGACY_DRIFT_CI232' /opt/gitops/flux/nimbus.yaml
sed -i 's|LEGACY_DRIFT_CI232|name: nimbus|g' /opt/gitops/flux/nimbus.yaml
cat /opt/gitops/flux/nimbus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/nimbus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
