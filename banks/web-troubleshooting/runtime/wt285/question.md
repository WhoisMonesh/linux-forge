# Fix Tomcat Insufficient 64m Heap OOM (assets)

Tomcat for `assets` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-assets/bin/setenv.sh`.
