# Fix Tomcat Insufficient 64m Heap OOM (erp)

Tomcat for `erp` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-erp/bin/setenv.sh`.
