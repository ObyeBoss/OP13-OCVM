#!/system/bin/sh
if [ -f "$MODDIR/persist.prop" ]; then
  awk -F= '/^[a-zA-Z0-9_.-]+=/{print $1}' "$MODDIR/persist.prop" | while read -r prop; do
    resetprop -p --delete "$prop" >/dev/null 2>&1
  done
fi
if [ -f $INFO ]; then
  while read LINE; do
    if [ "$(echo -n $LINE | tail -c 1)" == "~" ]; then
      continue
    elif [ -f "$LINE~" ]; then
      mv -f $LINE~ $LINE
    else
      rm -f $LINE
      while true; do
        LINE=$(dirname $LINE)
        [ "$(ls -A $LINE 2>/dev/null)" ] && break 1 || rm -rf $LINE
      done
    fi
  done < $INFO
  rm -f $INFO
fi
su -c "pm clear com.oplus.camera"; stop cameraserver; start cameraserver; rm "$0"

