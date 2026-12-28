# Fix Tomcat Insufficient 64m Heap OOM (feed)

Tomcat for `feed` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-feed/bin/setenv.sh`.
