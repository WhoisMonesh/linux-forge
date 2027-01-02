```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/cedar.yaml
sed -i 's|legacy_runner_stage|name: cedar|g' /opt/gitops/argocd/cedar.yaml
cat /opt/gitops/argocd/cedar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/cedar.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
