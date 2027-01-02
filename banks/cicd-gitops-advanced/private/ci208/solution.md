```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/forge.yaml
sed -i 's|legacy_runner_stage|name: forge|g' /opt/gitops/flux/forge.yaml
cat /opt/gitops/flux/forge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/forge.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
