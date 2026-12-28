```bash
grep -n 'LEGACY_DRIFT_SR043' /opt/chaos/pod/git.yaml
sed -i 's|LEGACY_DRIFT_SR043|name: kill-git|g' /opt/chaos/pod/git.yaml
cat /opt/chaos/pod/git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
