#!/system/bin/sh

ui_print "*****************************************"
ui_print "          b00tanimationLoader            "
ui_print "*****************************************"
ui_print "- Auto-detecting system bootanimation path..."

# 1. Список пріоритетних системних шляхів
POSSIBLE_SYS_PATHS="
/system/product/media/bootanimation.zip
/system/system_ext/media/bootanimation.zip
/system/media/bootanimation.zip
/vendor/media/bootanimation.zip
/oem/media/bootanimation.zip
/product/media/bootanimation.zip
/system_ext/media/bootanimation.zip
"

FOUND_SYS_PATH=""

for path in $POSSIBLE_SYS_PATHS; do
    if [ -f "$path" ]; then
        FOUND_SYS_PATH="$path"
        break
    fi
done

# Глибокий пошук по системі, якщо стандартні шляхи порожні
if [ -z "$FOUND_SYS_PATH" ]; then
    ui_print "- Standard paths empty, running deep system scan..."
    FOUND_SYS_PATH=$(find /system /product /system_ext /vendor -name "bootanimation.zip" 2>/dev/null | head -n 1)
fi

if [ -n "$FOUND_SYS_PATH" ]; then
    ui_print "- System target found: $FOUND_SYS_PATH"
    case "$FOUND_SYS_PATH" in
        /system/*)
            TARGET_FILE="$MODPATH$FOUND_SYS_PATH"
            ;;
        *)
            TARGET_FILE="$MODPATH/system$FOUND_SYS_PATH"
            ;;
    esac
else
    ui_print "! Original bootanimation.zip not found."
    ui_print "- Falling back to: /system/product/media/bootanimation.zip"
    TARGET_FILE="$MODPATH/system/product/media/bootanimation.zip"
fi

# Зберігаємо знайдений системний шлях у конфіг
echo "TARGET_FILE=\"$TARGET_FILE\"" > "$MODPATH/config.sh"

# 2. Автовизначення шляху до внутрішньої пам'яті користувача
USER_DIR=""
for storage in "/data/media/0" "/sdcard" "/storage/emulated/0"; do
    if [ -d "$storage" ]; then
        USER_DIR="$storage/b00tanimationLoader"
        break
    fi
done

# Якщо жоден не знайдено (рідкісний випадок), ставимо стандартний
[ -z "$USER_DIR" ] && USER_DIR="/sdcard/b00tanimationLoader"

mkdir -p "$USER_DIR"

# Створюємо інструкцію для користувача
cat << 'EOF' > "$USER_DIR/README.txt"
=== b00tanimationLoader ===

1. Place your custom boot animation (.zip) into this folder:
   sdcard/b00tanimationLoader/
2. You can name it "bootanimation.zip" or keep any other ".zip" filename.
3. Make sure the zip archive is packed with "Store" (no compression) method.
4. Reboot your device to apply!

To restore the stock animation, simply delete your .zip file from this folder and reboot.
EOF

ui_print "- User folder ready: sdcard/b00tanimationLoader/"
ui_print "- Drop any valid bootanimation .zip there and reboot."

set_perm_recursive "$MODPATH" 0 0 0755 0644
