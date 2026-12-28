```bash
grep -n 'LEGACY_DRIFT_CI205' /opt/gitops/flux/falcon.yaml
sed -i 's|LEGACY_DRIFT_CI205|name: falcon|g' /opt/gitops/flux/falcon.yaml
cat /opt/gitops/flux/falcon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/falcon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
