# Fix Tomcat Insufficient 64m Heap OOM (booking)

Tomcat for `booking` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-booking/bin/setenv.sh`.
