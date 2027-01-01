## v1.1 (2027-01-01)
- **Fixed Magisk Module Format:** Renamed `customise.sh` to `customize.sh` for proper Magisk, KernelSU, and APatch compatibility.
- **Persistent Boot Animation Path:** Switched to saving a relative target path (`REL_TARGET`) in `config.sh` instead of temporary `$MODPATH`, ensuring the custom animation persists after reboot.
- **SELinux Context Support:** Added `chcon u:object_r:system_file:s0` to prevent black screens caused by SELinux denials on modern Android versions.
- **Improved Stability:** Replaced external `find` call with a native shell loop and added safety checks in `post-fs-data.sh`.

## v1.0
- Initial release.
