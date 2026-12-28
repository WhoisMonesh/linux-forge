# Fix Tomcat Insufficient 64m Heap OOM (geo)

Tomcat for `geo` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-geo/bin/setenv.sh`.
