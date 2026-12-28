```bash
sed -i 's|SECRET_BAD=1|SECRET_SAFE=1|g' /opt/fix-perm/ing.env
cat /opt/fix-perm/ing.env
```

**Why:** Replacing `SECRET_BAD=1` with `SECRET_SAFE=1` restores valid configuration (`SECRET_SAFE=1`) without duplicating keys or corrupting the file.
