```bash
grep -n 'LEGACY_DRIFT_CI216' /opt/gitops/flux/iron.yaml
sed -i 's|LEGACY_DRIFT_CI216|name: iron|g' /opt/gitops/flux/iron.yaml
cat /opt/gitops/flux/iron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/iron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
