```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/node.yaml
sed -i 's|legacy_runner_stage|name: node|g' /opt/gitops/argocd/node.yaml
cat /opt/gitops/argocd/node.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/node.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
