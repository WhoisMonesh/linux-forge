# Tomcat JVM Heap & G1GC Tuning (2048m) for ledger

Create executable `/opt/tomcat-ledger/bin/setenv.sh` configuring `-Xms2048m -Xmx2048m -XX:+UseG1GC`.
