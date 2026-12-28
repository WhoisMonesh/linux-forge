# Fix Tomcat Invalid Connector Port (grpc)

Tomcat for `grpc` fails to bind because `/opt/tomcat-fix-grpc/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
