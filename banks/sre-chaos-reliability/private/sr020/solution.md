```bash
grep -n 'LEGACY_DRIFT_SR020' /opt/chaos/pod/chat.yaml
sed -i 's|LEGACY_DRIFT_SR020|name: kill-chat|g' /opt/chaos/pod/chat.yaml
cat /opt/chaos/pod/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
