```bash
grep -n 'LEGACY_DRIFT_CI235' /opt/gitops/flux/oasis.yaml
sed -i 's|LEGACY_DRIFT_CI235|name: oasis|g' /opt/gitops/flux/oasis.yaml
cat /opt/gitops/flux/oasis.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/oasis.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
