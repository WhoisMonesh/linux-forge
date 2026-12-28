```bash
grep -n 'LEGACY_DRIFT_CI177' /opt/gitops/argocd/orbit.yaml
sed -i 's|LEGACY_DRIFT_CI177|name: orbit|g' /opt/gitops/argocd/orbit.yaml
cat /opt/gitops/argocd/orbit.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/orbit.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
