#!/usr/bin/env zsh
mv ~/.zsh_history ~/.zsh_history_bad     # move the corrupted file  to a dump file
strings ~/.zsh_history_bad > ~/.zsh_history     # write all printable strings into a new file
fc -R ~/.zsh_history        # reload the history
rm ~/.zsh_history_bad       # remove dump file
