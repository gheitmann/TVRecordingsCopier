# TV Recordings Copier and Deleter 1.2.0.999 for MediaPortal 1.39

## Original project

- Original repository: https://www.team-mediaportal.com/extensions/plugins/television/recordings-copier-and-deleter
- Original author(s): DJBlu
- Licence: Freeware / GNU General Public License (per the original extension listing).
- This repository is an unofficial MediaPortal 1.39 port maintained by the
  Mediaportal-Plugin-Team. All credit for the original work remains with its authors.

Compatibility port of TV Recordings Copier and Deleter: no source code was publicly available; the original plugin binary from the upstream package is redistributed unchanged except for the assembly-level `CompatibleVersion("1.39.0.0")` attribute added with Mono.Cecil.

| Item | Value |
|---|---|
| Version | 1.2.0.999 |
| Package | `TVRecordingsCopierSetup_v1.2.0.999.exe` |
| Target | MediaPortal 1.39 / .NET Framework 4.x CLR |
| Verification | 1.39 TV Server smoke test: plugin type `TV_Recordings_Copier_and_Deleter.Recordings_Mover`, Name `TV Recordings Copier`, Author DJBlu, `IsPluginCompatible=True` |
| Extension GUID | `62d38f53-92a0-4ba8-9a03-6cf90235d7cf` |

- TV Server plugin. Setup UI requires the live TV Server database; not exercised against a recording database.
- No upstream MPEI manifest existed; NSIS installer copies the DLL to the TV Server plugins folder.
