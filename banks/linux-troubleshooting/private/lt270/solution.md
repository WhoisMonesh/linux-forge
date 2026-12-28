```bash
grep -n 'INVALID_CRON' /etc/cron.d/fix-cli
sed -i 's|INVALID_CRON|0 * * * *|g' /etc/cron.d/fix-cli
cat /etc/cron.d/fix-cli
```

**Root cause & fix:** Replacing `INVALID_CRON` with `0 * * * *` restores valid configuration (`0 * * * *`) without duplicating keys or corrupting the file.
