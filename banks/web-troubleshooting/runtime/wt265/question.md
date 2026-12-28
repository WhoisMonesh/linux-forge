# Fix Tomcat Invalid Connector Port (events)

Tomcat for `events` fails to bind because `/opt/tomcat-fix-events/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
