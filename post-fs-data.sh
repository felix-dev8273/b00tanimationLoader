#!/system/bin/sh

MODDIR=${0%/*}
[ -f "$MODDIR/config.sh" ] && . "$MODDIR/config.sh"

[ -z "$REL_TARGET" ] && exit 0
TARGET_FILE="$MODDIR$REL_TARGET"

for storage in "/data/media/0" "/sdcard" "/storage/emulated/0"; do
    if [ -d "$storage/b00tanimationLoader" ]; then
        USER_DIR="$storage/b00tanimationLoader"
        break
    fi
done

TARGET_DIR=$(dirname "$TARGET_FILE")
USER_ANIM=""

if [ -n "$USER_DIR" ]; then

    if [ -f "$USER_DIR/bootanimation.zip" ]; then
        USER_ANIM="$USER_DIR/bootanimation.zip"
    else
  
        for file in "$USER_DIR"/*.zip "$USER_DIR"/*.ZIP; do
            if [ -f "$file" ]; then
                USER_ANIM="$file"
                break
            fi
        done
    fi
fi

if [ -n "$USER_ANIM" ] && [ -f "$USER_ANIM" ]; then
    mkdir -p "$TARGET_DIR"
    cp -f "$USER_ANIM" "$TARGET_FILE"
    chmod 0644 "$TARGET_FILE"
    chown 0:0 "$TARGET_FILE"
    chcon u:object_r:system_file:s0 "$TARGET_FILE" 2>/dev/null
else
    rm -f "$TARGET_FILE"
fi
