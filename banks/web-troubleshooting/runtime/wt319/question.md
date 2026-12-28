# Fix Tomcat Insufficient 64m Heap OOM (hr)

Tomcat for `hr` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-hr/bin/setenv.sh`.
