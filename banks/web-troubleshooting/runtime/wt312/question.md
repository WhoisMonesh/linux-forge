# Fix Tomcat Insufficient 64m Heap OOM (forum)

Tomcat for `forum` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-forum/bin/setenv.sh`.
