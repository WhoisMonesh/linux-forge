```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/iron.yaml
sed -i 's|legacy_runner_stage|name: iron|g' /opt/gitops/flux/iron.yaml
cat /opt/gitops/flux/iron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/iron.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
