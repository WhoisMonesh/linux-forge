```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/beta.yaml
sed -i 's|legacy_runner_stage|name: beta|g' /opt/gitops/argocd/beta.yaml
cat /opt/gitops/argocd/beta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/beta.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
