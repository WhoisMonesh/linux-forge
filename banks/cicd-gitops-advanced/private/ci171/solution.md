```bash
grep -n 'LEGACY_DRIFT_CI171' /opt/gitops/argocd/nexus.yaml
sed -i 's|LEGACY_DRIFT_CI171|name: nexus|g' /opt/gitops/argocd/nexus.yaml
cat /opt/gitops/argocd/nexus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/nexus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
