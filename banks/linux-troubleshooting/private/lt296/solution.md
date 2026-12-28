```bash
sed -i 's|INVALID_CRON|0 * * * *|g' /etc/cron.d/fix-hook
cat /etc/cron.d/fix-hook
```

**Why:** Replacing `INVALID_CRON` with `0 * * * *` restores valid configuration (`0 * * * *`) without duplicating keys or corrupting the file.
