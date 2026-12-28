```bash
grep -n 'INVALID_CRON' /etc/cron.d/fix-git
sed -i 's|INVALID_CRON|0 * * * *|g' /etc/cron.d/fix-git
cat /etc/cron.d/fix-git
```

**Root cause & fix:** Replacing `INVALID_CRON` with `0 * * * *` restores valid configuration (`0 * * * *`) without duplicating keys or corrupting the file.
