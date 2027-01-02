```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/alpha.yaml
sed -i 's|legacy_runner_stage|name: alpha|g' /opt/gitops/argocd/alpha.yaml
cat /opt/gitops/argocd/alpha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/alpha.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
