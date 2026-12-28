# Fix Broken fstab AutoMount Option (cron)

Boot stalled due to invalid mount option **`invalid_opt`** in `/etc/fstab.d/fix-cron.conf`. Replace it with **`defaults,nofail`**.
