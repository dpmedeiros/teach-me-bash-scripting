# Bash scripting resources

## Knowledge

### Shell language and portability

- Look up the exact expansion, redirection, function, array, or job-control rule after trying the short example. The local Bash builtin `help` also documents the interpreter you are using. [GNU Bash Reference Manual](https://www.gnu.org/software/bash/manual/bash.html)
- Check the guarantees made by POSIX.1-2024 and the spelling of each utility option. Look at deployment targets as well when a portable script must run on older systems. [POSIX Shell Command Language](https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html) · [POSIX Shell and Utilities](https://pubs.opengroup.org/onlinepubs/9799919799/utilities/contents.html)
- For a concrete distribution's base utilities, shell choices, and examples of using them together, consult the distribution's own guide. [Debian Reference, Programming](https://www.debian.org/doc/manuals/debian-reference/ch12.en.html)

### Utilities and data processing

- For GNU implementations of everyday commands including `sort`, `join`, `stat`, `df` and `mktemp`, consult the individual command's manual section. File comparison and tree traversal have separate maintainers and manuals. [GNU Coreutils](https://www.gnu.org/software/coreutils/manual/coreutils.html) · [GNU Diffutils](https://www.gnu.org/software/diffutils/manual/diffutils.html) · [GNU Findutils](https://www.gnu.org/software/findutils/manual/find.html)
- Look up pattern syntax, selection statuses, and stream editing in the tool that owns the operation. [GNU grep](https://www.gnu.org/software/grep/manual/grep.html) · [GNU sed](https://www.gnu.org/software/sed/manual/sed.html)
- Learn record and field processing from the GNU awk authors. Use the POSIX entry to check whether a feature is available to scripts that call plain `awk`. [GNU Awk User's Guide](https://www.gnu.org/software/gawk/manual/gawk.html) · [POSIX awk](https://pubs.opengroup.org/onlinepubs/9799919799/utilities/awk.html)
- Check how an archive stores names and how the compression layer checks its own stream before running a restore exercise. [GNU tar](https://www.gnu.org/software/tar/manual/tar.html) · [GNU gzip](https://www.gnu.org/software/gzip/manual/gzip.html)

### Running and checking jobs

- For a report that readers can open while it is being replaced, check the documented rename guarantees. For serializing cooperating writers on Linux, use the locking interface's own manual. [POSIX rename](https://pubs.opengroup.org/onlinepubs/9799919799/functions/rename.html) · [util-linux flock manual](https://man7.org/linux/man-pages/man1/flock.1.html)
- For a scheduled job, check the implementation actually installed on the target machine. [Cronie crontab manual](https://github.com/cronie-crond/cronie/blob/master/man/crontab.5) · [systemd timers](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html)
- ShellCheck explains source-level diagnostics and their suggested remedies. Use it alongside runtime tests when it is available. [ShellCheck](https://www.shellcheck.net/)

### Optional zsh appendix for macOS

- Check the interpreter selected by Terminal and look up macOS command flags when adapting GNU/Linux examples. [Apple Terminal User Guide](https://support.apple.com/guide/terminal/change-the-default-shell-trml113/mac) · [Apple’s stat manual](https://github.com/apple-oss-distributions/file_cmds/blob/main/stat/stat.1)
- Look up native array indexing, parameter modifiers and glob qualifiers, including per-pattern handling of no matches. [zsh parameters](https://zsh.sourceforge.io/Doc/Release/Parameters.html) · [zsh expansion](https://zsh.sourceforge.io/Doc/Release/Expansion.html)
- Use the function and completion chapters when writing a reusable command and teaching Tab which arguments it accepts. [zsh functions](https://zsh.sourceforge.io/Doc/Release/Functions.html) · [zsh completion system](https://zsh.sourceforge.io/Doc/Release/Completion-System.html)

## Wisdom (Communities)

- GNU's `help-bash` mailing list is a place to compare behavior with experienced shell users. Search the archive by command or option. A small reproducible example, the output of `bash --version`, and the expected result make a question easier to answer. [GNU help-bash archive](https://lists.gnu.org/archive/html/help-bash/)
