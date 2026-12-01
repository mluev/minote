# Storage and privacy

Minote stores notes on your device by default. You can use it without an account. Minote declares zero tracking and data collection in its [app privacy manifest](../Support/PrivacyInfo.xcprivacy).

## Where notes live

| Storage | Where to look |
| --- | --- |
| Local on Mac | **File → Show Library in Finder**. The sandboxed app keeps the library in `~/Library/Containers/com.mlutfullaev.minote/Data/Library/Application Support/Minote/Notes`. |
| Local on iPhone or iPad | In Files, open **On My iPhone** or **On My iPad**, then **Minote**. |
| iCloud Drive | In builds with the Apple iCloud entitlement, Minote can keep the library in the **Minote** folder in iCloud Drive if you enable that option. |
| Files opened from Finder | Minote saves changes to the original file. |

Plain notes are Markdown or text files. Manual folder order and sort settings may be stored in hidden `.minote-folder` files. For a complete backup, copy the library folder with its hidden files. If the library is in iCloud Drive, make sure its contents are downloaded before copying it.

When a previously nonempty note is emptied, Minote keeps a device-local backup. On Mac these copies are in `Backups` alongside the local `Notes` directory in the app container. Back up your library separately to protect it from device loss.

## What locking covers

Minote encrypts locked note contents with AES-GCM and saves them as `.mdlock` files. Filenames and folder names remain visible. Copies made elsewhere before locking may still contain plain text.

A library password must have at least 12 characters. If your device supports it, you can enable Touch ID or Face ID for unlocking. Minote shows a recovery key during setup. Keep it outside the library. If you lose access to the password, recovery key, and an enrolled biometric unlock, there is no account that can restore access.

When backing up a locked library, include the `.mdlock` files and the hidden `.minote-vault` file. Keep the recovery key in a separate location.
