#!/system/bin/sh
MODDIR=${0%/*}
persist_dir=/data/adb/bootanimation
bootani_file=$persist_dir/bootanimation.zip

[ -f "$persist_dir/disable" ] && exit


[ ! -f "$bootani_file" ] && exit 1
system_path="$(cat "$persist_dir/bootanimation_path.txt")"
if [ ! -f "$system_path" ]; then
	[ -f "$persist_dir/bootanimation_path.txt" ] && rm "$persist_dir/bootanimation_path.txt"
	"$MODDIR/create_bootanimation_pathfile.sh" || exit
	# reassign variables
	system_path="$(cat "$persist_dir/bootanimation_path.txt")"
fi


umount -l "$system_path"
bootani_con="$(ls -Z "$system_path" 2>/dev/null | awk '{print $1}')"
if [ -n "$bootani_con" ] && [ "$bootani_con" != "?" ]; then
	chcon "$bootani_con" "$bootani_file" 2>/dev/null || log -t bootanimation-module-ronux "Failed to set SELinux context ($bootani_con) on $bootani_file"
else
	log -t bootanimation-module-ronux "Could not determine SELinux context for $system_path"
fi
mount --bind "$bootani_file" "$system_path"
