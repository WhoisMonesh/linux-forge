```bash
grep -n 'LEGACY_DRIFT_CI198' /opt/gitops/flux/comet.yaml
sed -i 's|LEGACY_DRIFT_CI198|name: comet|g' /opt/gitops/flux/comet.yaml
cat /opt/gitops/flux/comet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/comet.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
