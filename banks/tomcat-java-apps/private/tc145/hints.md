Inspect `/opt/tomcat-events/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/eventsDS"` without deleting the rest of the file.
