# Fix Tomcat Insufficient 64m Heap OOM (catalog)

Tomcat for `catalog` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-catalog/bin/setenv.sh`.
