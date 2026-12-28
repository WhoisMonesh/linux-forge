Inspect `/opt/tomcat-config/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/configDS"` without deleting the rest of the file.
