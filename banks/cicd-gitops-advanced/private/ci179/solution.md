```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/oxide.yaml
sed -i 's|legacy_runner_stage|name: oxide|g' /opt/gitops/argocd/oxide.yaml
cat /opt/gitops/argocd/oxide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/oxide.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
