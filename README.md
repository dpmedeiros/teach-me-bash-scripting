# Teach Me Bash Scripting

A hands-on course in writing Bash scripts on Linux. Across 40 lessons, you’ll use Bash, GNU utilities, and POSIX tools to process text, manage files, and build command-line programs that report failures correctly. An optional eight-lesson zsh appendix covers scripting and interactive features for Mac users.

## Start here

Open the course in your browser. The first lesson asks you to write a script that keeps a build name such as `release candidate` intact when you pass it on the command line. [Course home](https://dpmedeiros.github.io/teach-me-bash-scripting/) · [Lesson 1](https://dpmedeiros.github.io/teach-me-bash-scripting/lessons/0001-write-your-first-script.html) · [Optional zsh appendix](https://dpmedeiros.github.io/teach-me-bash-scripting/appendix/zsh/)

To work offline, clone the repository and open [index.html](index.html) from the clone in your browser.

```sh
git clone https://github.com/dpmedeiros/teach-me-bash-scripting.git
cd teach-me-bash-scripting
```

## Run the exercises

Follow the practice setup on the course home to start each Bash lesson in an empty directory. Predict the result, run the example, and write your own solution before opening the worked answer. The zsh appendix has its own setup for a fresh zsh session.

If you already write scripts, try an independent project. You’ll package a release tree, distinguish a full disk from a failed measurement, or publish a build report that preserves the last good result when an input row is malformed. [Independent projects](https://dpmedeiros.github.io/teach-me-bash-scripting/#projects)

For the build report, save your solution as `practice/report.sh` and run the checker from the repository root. It creates its own sample files and reports which cases pass.

```sh
bash labs/check-report.sh practice/report.sh
```

## References and course records

- Look up shell expansion, redirection, and exit status in the [Bash field guide](https://dpmedeiros.github.io/teach-me-bash-scripting/reference/field-guide.html).
- Choose a utility for a file or text-processing job with the [Linux toolbox](https://dpmedeiros.github.io/teach-me-bash-scripting/reference/toolbox.html).
- Read the [course mission](MISSION.md), [teaching notes](NOTES.md), and [primary sources](RESOURCES.md) for the learning goals and the manuals behind the exercises.

## Add a lesson

Open your local clone in Codex with the Matt Pocock Skills plugin enabled. Type `$` in the chat composer and select `mattpocock-skills:teach`. [Install the plugin](https://github.com/mattpocock/skills#1-get-the-skills) · [Read the teach skill](https://github.com/mattpocock/skills/blob/main/skills/productivity/teach/SKILL.md)

> Continue the Bash course from an exercise I’ve completed. Give me one short lesson, a script to write from scratch, and a way to check both the successful run and a failure.

Ask the tutor to read `MISSION.md`, choose a primary source from `RESOURCES.md`, and reuse the shared files in `assets/`. Save the next numbered Bash lesson in `lessons/` and link it from `index.html`. Zsh lessons have their own sequence and index in `appendix/zsh/`.

Git ignores your scripts in `practice/` and personal notes in `learning-records/`. In a fresh clone, tell the tutor which exercises you’ve already worked through.
