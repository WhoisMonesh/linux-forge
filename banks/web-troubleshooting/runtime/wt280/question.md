# Fix Tomcat Invalid Connector Port (identity)

Tomcat for `identity` fails to bind because `/opt/tomcat-fix-identity/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
