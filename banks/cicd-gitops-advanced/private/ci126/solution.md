```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/zeta.yaml
sed -i 's|legacy_runner_stage|name: zeta|g' /opt/gitops/argocd/zeta.yaml
cat /opt/gitops/argocd/zeta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/zeta.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
