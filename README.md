# Adventure Game Studio Test Games

This repository contains game projects for automatic testing of Adventure Game Studio features. These games are intended to be run *without human interference*, all tests performed by the game script itself. This is achieved by the use of the "tap" script module, that records results of tests in a text file in a uniform manner, after that the output file may be parsed for failed tests detection.

These games are used in continuous integration pipeline of the main AGS repository.

The repository hosts a game project per each distinct engine release. `ags3/auto-test` corresponds to the latest 3.x version. Older 3.x versions are given dedicated projects named `auto-test-3.6.1`, `auto-test-3.6.2`, and similar. `ags4/auto-test` is AGS 4.0 project.


## Contributing

If possible, open an issue to discuss new test games before creating a Pull Request.

Any assets used in test games must adhere to the CC0 Creative Commons license.


## License

The test games in this repository are licensed under the MIT License.
