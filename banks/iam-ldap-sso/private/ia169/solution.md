```bash
grep -n 'legacy_group_ia169' /etc/sssd/conf.d/grpc.conf
sed -i 's|legacy_group_ia169|[domain/grpc.internal]|g' /etc/sssd/conf.d/grpc.conf
chmod 0600 /etc/sssd/conf.d/grpc.conf
cat /etc/sssd/conf.d/grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/grpc.conf` contained a drifted/misconfigured value (`legacy_group_ia169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
