```bash
sed -i 's|INVALID_CRON|0 * * * *|g' /etc/cron.d/fix-job
cat /etc/cron.d/fix-job
```

**Why:** Replacing `INVALID_CRON` with `0 * * * *` restores valid configuration (`0 * * * *`) without duplicating keys or corrupting the file.
