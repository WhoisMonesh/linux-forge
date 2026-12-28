# Fix Tomcat Insufficient 64m Heap OOM (events)

Tomcat for `events` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-events/bin/setenv.sh`.
