# Fix Tomcat Invalid Connector Port (api)

Tomcat for `api` fails to bind because `/opt/tomcat-fix-api/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
