```bash
sed -i 's|SECRET_BAD=1|SECRET_SAFE=1|g' /opt/fix-perm/docs.env
cat /opt/fix-perm/docs.env
```

**Why:** Replacing `SECRET_BAD=1` with `SECRET_SAFE=1` restores valid configuration (`SECRET_SAFE=1`) without duplicating keys or corrupting the file.
