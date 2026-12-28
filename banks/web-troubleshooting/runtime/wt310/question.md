# Fix Tomcat Insufficient 64m Heap OOM (flags)

Tomcat for `flags` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-flags/bin/setenv.sh`.
