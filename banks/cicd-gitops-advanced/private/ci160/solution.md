```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/kite.yaml
sed -i 's|legacy_runner_stage|name: kite|g' /opt/gitops/argocd/kite.yaml
cat /opt/gitops/argocd/kite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/kite.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
