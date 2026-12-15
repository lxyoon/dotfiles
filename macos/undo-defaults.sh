#!/bin/zsh
B=~/Claude/setup-backup-20261214
for f in $B/*.plist; do n=$(basename $f .plist); case $n in currentHost-NSGlobalDomain) defaults -currentHost import NSGlobalDomain $f;; currentHost-controlcenter) defaults -currentHost import com.apple.controlcenter $f;; *) defaults import $n $f;; esac; done
killall Dock Finder SystemUIServer ControlCenter 2>/dev/null; pkill -x Rectangle; sleep 1; open -a Rectangle
