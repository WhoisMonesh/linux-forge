```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/granite.yaml
sed -i 's|legacy_runner_stage|name: granite|g' /opt/gitops/flux/granite.yaml
cat /opt/gitops/flux/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/granite.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
