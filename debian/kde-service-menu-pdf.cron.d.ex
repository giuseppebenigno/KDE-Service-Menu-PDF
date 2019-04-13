#
# Regular cron jobs for the kde-service-menu-pdf package
#
0 4	* * *	root	[ -x /usr/bin/kde-service-menu-pdf_maintenance ] && /usr/bin/kde-service-menu-pdf_maintenance
