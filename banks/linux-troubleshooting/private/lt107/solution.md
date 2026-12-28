```bash
grep -n 'SECRET_BAD=1' /opt/fix-perm/grpc.env
sed -i 's|SECRET_BAD=1|SECRET_SAFE=1|g' /opt/fix-perm/grpc.env
cat /opt/fix-perm/grpc.env
```

**Root cause & fix:** Replacing `SECRET_BAD=1` with `SECRET_SAFE=1` restores valid configuration (`SECRET_SAFE=1`) without duplicating keys or corrupting the file.
