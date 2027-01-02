```bash
grep -n 'restart_policy_never' /etc/systemd/system/watch-mesh.path
sed -i 's|restart_policy_never|PathChanged=/opt/watch/mesh|g' /etc/systemd/system/watch-mesh.path
cat /etc/systemd/system/watch-mesh.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-mesh.path` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
