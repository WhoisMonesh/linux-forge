# Fix Tomcat Invalid Connector Port (docs)

Tomcat for `docs` fails to bind because `/opt/tomcat-fix-docs/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
