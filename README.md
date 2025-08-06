# Zsh History Repair Script

This script is designed to **repair a corrupted `~/.zsh_history` file** by extracting readable strings and rebuilding the file safely.

## 🧾 What It Does

1. Moves the corrupted `~/.zsh_history` file to a backup (`~/.zsh_history_bad`).
2. Uses the `strings` command to extract all printable text from the backup.
3. Saves this extracted output into a new `~/.zsh_history` file.
4. Reloads the history into the current shell using `fc -R`.
5. Deletes the backup file.

## 📜 Script

```zsh
#!/usr/bin/env zsh

mv ~/.zsh_history ~/.zsh_history_bad     # move the corrupted file to a dump file
strings ~/.zsh_history_bad > ~/.zsh_history     # write all printable strings into a new file
fc -R ~/.zsh_history        # reload the history
rm ~/.zsh_history_bad       # remove dump file
```
## 🛠️ Usage
1. Save the script as `fix_zsh.zsh`.
2. Make it executable: 
    ```bash
    chmod +x fix_zsh.zsh
    ```
3. Run the script:
    ```bash
    ./fix_zsh.zsh
    ```
> 💡 Make sure you’re using zsh, as this script is designed specifically for it.

## ⚠️ Notes
* This script does not guarantee full recovery, only the retrieval of readable commands.
* The original corrupted history is backed up as ~/.zsh_history_bad before being deleted.
* __Use at your own risk.__

## ✅ Requirements
* `zsh` shell
* `strings` command

## License
This script is free to use and share.