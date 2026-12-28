# Fix Tomcat Insufficient 64m Heap OOM (cdn)

Tomcat for `cdn` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-cdn/bin/setenv.sh`.
