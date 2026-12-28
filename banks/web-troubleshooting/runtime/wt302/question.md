# Fix Tomcat Insufficient 64m Heap OOM (downloads)

Tomcat for `downloads` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-downloads/bin/setenv.sh`.
