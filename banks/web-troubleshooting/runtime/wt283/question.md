# Fix Tomcat Insufficient 64m Heap OOM (analytics)

Tomcat for `analytics` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-analytics/bin/setenv.sh`.
