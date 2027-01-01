#!/system/bin/sh

MODDIR=${0%/*}
[ -f "$MODDIR/config.sh" ] && . "$MODDIR/config.sh"

# Автоматично знаходимо активну точку монтування внутрішньої пам'яті
USER_DIR=""
for storage in "/data/media/0" "/sdcard" "/storage/emulated/0"; do
    if [ -d "$storage/b00tanimationLoader" ]; then
        USER_DIR="$storage/b00tanimationLoader"
        break
    fi
done

TARGET_DIR=$(dirname "$TARGET_FILE")
USER_ANIM=""

if [ -n "$USER_DIR" ]; then
    # Спочатку шукаємо конкретно bootanimation.zip
    if [ -f "$USER_DIR/bootanimation.zip" ]; then
        USER_ANIM="$USER_DIR/bootanimation.zip"
    else
        # Якщо немає — автоматично беремо перший знайдений .zip файл у теці
        USER_ANIM=$(find "$USER_DIR" -maxdepth 1 -type f -iname "*.zip" 2>/dev/null | head -n 1)
    fi
fi

if [ -n "$USER_ANIM" ] && [ -f "$USER_ANIM" ]; then
    mkdir -p "$TARGET_DIR"
    cp -f "$USER_ANIM" "$TARGET_FILE"
    chmod 0644 "$TARGET_FILE"
    chown 0:0 "$TARGET_FILE"
else
    # Якщо файлу немає — видаляємо підміну (повертається стокова анімація)
    rm -f "$TARGET_FILE"
fi
