# Fix Tomcat Insufficient 64m Heap OOM (checkout)

Tomcat for `checkout` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-checkout/bin/setenv.sh`.
