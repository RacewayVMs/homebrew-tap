# Raceway tools for Homebrew

Find the right Xcode command before a build or diagnose the first failure afterward. Both tools run locally on macOS and Linux. They need no account or network connection after installation. Running the suggested Xcode commands requires a suitable Mac.

## Install

```sh
brew install racewayvms/tap/raceway-check racewayvms/tap/raceway-doctor
```

Homebrew may ask you to trust this third-party tap. Review the [Check formula](Formula/raceway-check.rb) and [Doctor formula](Formula/raceway-doctor.rb) first. Each pins a versioned source archive by SHA-256 and uses Homebrew’s Python in isolated mode.

## Try it

From a project checkout, inspect a shared scheme or a Swift package without executing the project.

```sh
raceway-check .
```

Run the bundled example. Lines 3 and 5 show a missing destination and the missing Simulator runtime behind it.

```sh
raceway-doctor "$(brew --prefix raceway-doctor)/share/raceway-doctor/example.log"
```

For a real job, use `raceway-doctor --json job.log` on an extracted plain-text log. Exit code 0 means a known pattern matched, 1 means none matched and 2 means a usage or input error. Check the job’s own status to determine whether it failed. Keep logs private.

[Raceway Check](https://raceway.sh/raceway-check) · [Raceway Doctor](https://raceway.sh/raceway-doctor)

## Remove

```sh
brew uninstall raceway-check raceway-doctor
brew untap racewayvms/tap
```
