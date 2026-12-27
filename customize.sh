#!/system/bin/sh
persist_dir="/data/adb/bootanimation"

ui_print '- Installing Bootanimation Module without OverlayFS'
chmod +x $MODPATH/*.sh
"$MODPATH/create_bootanimation_pathfile.sh"
case $? in
	0) ;;
	100) abort '! Bootanimation file was not found in the system path' ;;
	*) abort '! Could not determine or save the bootanimation path' ;;
esac
ui_print '- Installed! Please reboot to use!'
