```bash
grep -n 'restart_policy_never' /etc/tmpfiles.d/grpc.conf
sed -i 's|restart_policy_never|/run/grpc|g' /etc/tmpfiles.d/grpc.conf
cat /etc/tmpfiles.d/grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/grpc.conf` contained a drifted/misconfigured value (`restart_policy_never`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
