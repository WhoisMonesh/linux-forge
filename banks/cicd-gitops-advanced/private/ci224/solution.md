```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/lens.yaml
sed -i 's|legacy_runner_stage|name: lens|g' /opt/gitops/flux/lens.yaml
cat /opt/gitops/flux/lens.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/lens.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
