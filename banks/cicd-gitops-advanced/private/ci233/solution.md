```bash
grep -n 'LEGACY_DRIFT_CI233' /opt/gitops/flux/node.yaml
sed -i 's|LEGACY_DRIFT_CI233|name: node|g' /opt/gitops/flux/node.yaml
cat /opt/gitops/flux/node.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/node.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
