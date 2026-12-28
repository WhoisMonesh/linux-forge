# Fix Tomcat Invalid Connector Port (config)

Tomcat for `config` fails to bind because `/opt/tomcat-fix-config/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
