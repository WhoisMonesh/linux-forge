```bash
grep -n 'LEGACY_DRIFT_CI239' /opt/gitops/flux/oxide.yaml
sed -i 's|LEGACY_DRIFT_CI239|name: oxide|g' /opt/gitops/flux/oxide.yaml
cat /opt/gitops/flux/oxide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/oxide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
