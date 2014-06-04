#! /bin/sh

echo "Requires sudo to install!"
	sudo install -m 755 bin/* "/usr/bin/"
	sudo install -m 644 desktop/*.desktop "`kde4-config --prefix`/share/kde4/services/ServiceMenus/"
	sudo install -m 644 doc/* "share/doc/kde-service-menu-pdf/"
echo "Service menu is now installed"
