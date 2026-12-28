```bash
grep -n 'LEGACY_DRIFT_CI230' /opt/gitops/flux/meteor.yaml
sed -i 's|LEGACY_DRIFT_CI230|name: meteor|g' /opt/gitops/flux/meteor.yaml
cat /opt/gitops/flux/meteor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/meteor.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
