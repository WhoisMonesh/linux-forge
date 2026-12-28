```bash
grep -n 'LEGACY_DRIFT_CI227' /opt/gitops/flux/meadow.yaml
sed -i 's|LEGACY_DRIFT_CI227|name: meadow|g' /opt/gitops/flux/meadow.yaml
cat /opt/gitops/flux/meadow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/meadow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
