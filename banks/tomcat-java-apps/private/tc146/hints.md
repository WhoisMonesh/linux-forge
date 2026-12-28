Inspect `/opt/tomcat-export/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/exportDS"` without deleting the rest of the file.
