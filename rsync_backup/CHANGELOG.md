## 1.2.0 (2027-01-01)

- Leave files and folders out of a backup: tap "Exclude files" next to a folder, open its subfolders and untick what you don't want to copy
- What is left out shows under its folder, one tap copies it again. A copy already on the backup disk stays there

## 1.1.0 (2026-12-31)

- The top of the page shows the progress and the result of the last backup or dry run: files to copy and to delete in each folder
- Logs open where you tap, and the list of a dry run says New, Changed or Delete instead of rsync's codes
- Shorter page on a phone: older backups and settings are folded

## 1.0.2 (2026-12-31)

- Fix "not found" when opening a log from Home Assistant

## 1.0.1 (2026-12-31)

- Compare the files as they are listed, instead of listing a whole folder first: rsync itself needs much less memory, and the page shows the number of files checked

## 1.0.0 (2026-12-31)

- Initial release: scheduled rsync copies between disks, with a page to choose the folders and follow the backups
