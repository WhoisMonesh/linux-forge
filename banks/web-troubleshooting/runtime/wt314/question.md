# Fix Tomcat Insufficient 64m Heap OOM (gateway)

Tomcat for `gateway` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-gateway/bin/setenv.sh`.
