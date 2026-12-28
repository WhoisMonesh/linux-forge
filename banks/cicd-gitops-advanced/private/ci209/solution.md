```bash
grep -n 'LEGACY_DRIFT_CI209' /opt/gitops/flux/frost.yaml
sed -i 's|LEGACY_DRIFT_CI209|name: frost|g' /opt/gitops/flux/frost.yaml
cat /opt/gitops/flux/frost.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/frost.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
