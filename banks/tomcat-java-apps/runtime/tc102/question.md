# Tomcat JVM Heap & G1GC Tuning (768m) for ingest

Create executable `/opt/tomcat-ingest/bin/setenv.sh` configuring `-Xms768m -Xmx768m -XX:+UseG1GC`.
