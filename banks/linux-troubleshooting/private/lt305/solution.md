```bash
sed -i 's|INVALID_CRON|0 * * * *|g' /etc/cron.d/fix-kiosk
cat /etc/cron.d/fix-kiosk
```

**Why:** Replacing `INVALID_CRON` with `0 * * * *` restores valid configuration (`0 * * * *`) without duplicating keys or corrupting the file.
