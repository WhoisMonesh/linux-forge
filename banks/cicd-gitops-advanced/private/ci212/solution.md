```bash
grep -n 'LEGACY_DRIFT_CI212' /opt/gitops/flux/granite.yaml
sed -i 's|LEGACY_DRIFT_CI212|name: granite|g' /opt/gitops/flux/granite.yaml
cat /opt/gitops/flux/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/granite.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
