# Fix Tomcat Insufficient 64m Heap OOM (dashboard)

Tomcat for `dashboard` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-dashboard/bin/setenv.sh`.
