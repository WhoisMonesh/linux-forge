```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/drift.yaml
sed -i 's|legacy_runner_stage|name: drift|g' /opt/gitops/argocd/drift.yaml
cat /opt/gitops/argocd/drift.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/drift.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
