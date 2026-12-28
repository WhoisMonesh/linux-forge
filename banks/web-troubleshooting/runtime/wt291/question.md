# Fix Tomcat Insufficient 64m Heap OOM (cart)

Tomcat for `cart` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-cart/bin/setenv.sh`.
