```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/bridge.yaml
sed -i 's|legacy_runner_stage|name: bridge|g' /opt/gitops/argocd/bridge.yaml
cat /opt/gitops/argocd/bridge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/bridge.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
