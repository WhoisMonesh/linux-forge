Inspect `/opt/tomcat-admin/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/adminDS"` without deleting the rest of the file.
