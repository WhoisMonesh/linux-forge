# Fix Broken fstab AutoMount Option (ci)

Boot stalled due to invalid mount option **`invalid_opt`** in `/etc/fstab.d/fix-ci.conf`. Replace it with **`defaults,nofail`**.
