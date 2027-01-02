```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/legacy.yaml
sed -i 's|legacy_runner_stage|name: legacy|g' /opt/gitops/flux/legacy.yaml
cat /opt/gitops/flux/legacy.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/legacy.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
