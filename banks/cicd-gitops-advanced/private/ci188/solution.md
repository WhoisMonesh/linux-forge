```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/omega.yaml
sed -i 's|legacy_runner_stage|name: omega|g' /opt/gitops/flux/omega.yaml
cat /opt/gitops/flux/omega.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/omega.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
