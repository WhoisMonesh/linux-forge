# Fix Broken fstab AutoMount Option (grpc)

Boot stalled due to invalid mount option **`invalid_opt`** in `/etc/fstab.d/fix-grpc.conf`. Replace it with **`defaults,nofail`**.
