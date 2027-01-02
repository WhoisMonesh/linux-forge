```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/granite.yaml
sed -i 's|legacy_runner_stage|name: granite|g' /opt/gitops/argocd/granite.yaml
cat /opt/gitops/argocd/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/granite.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
