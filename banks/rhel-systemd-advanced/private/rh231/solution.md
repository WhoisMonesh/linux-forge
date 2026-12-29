```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/grpc.conf
sed -i 's|deprecated_unit_val|/run/grpc|g' /etc/tmpfiles.d/grpc.conf
cat /etc/tmpfiles.d/grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/grpc.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
