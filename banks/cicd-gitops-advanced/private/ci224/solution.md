```bash
grep -n 'LEGACY_DRIFT_CI224' /opt/gitops/flux/lens.yaml
sed -i 's|LEGACY_DRIFT_CI224|name: lens|g' /opt/gitops/flux/lens.yaml
cat /opt/gitops/flux/lens.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/lens.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
