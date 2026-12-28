# Airthings Cloud binding for openHAB

Reads Airthings devices (Wave Plus, View Plus, Wave Mini, ...) through the Airthings consumer cloud API
(`ext-api.airthings.com`) using OAuth2 client credentials.

This is a third-party add-on. It is not the official `bluetooth.airthings` binding, which reads devices locally over
Bluetooth.

## Download

Jars are published as [GitHub Releases](https://github.com/jhoekstra/org.openhab.binding.airthingscloud/releases).
Pick the one matching your openHAB version:

| openHAB | Release | Source |
|---------|---------|--------|
| 5.3 and later (Jetty 12) | [`org.openhab.binding.airthingscloud-5.3.jar`](https://github.com/jhoekstra/org.openhab.binding.airthingscloud/releases/latest/download/org.openhab.binding.airthingscloud-5.3.jar) | `main` branch |
| 5.2.x (Jetty 9), occasional backports only | [`org.openhab.binding.airthingscloud-5.2.jar`](https://github.com/jhoekstra/org.openhab.binding.airthingscloud/releases/download/v20261228/org.openhab.binding.airthingscloud-5.2.jar) (20261228) | `5.2.x` branch |
| 4.1 | original version | `5.2.x` branch history (`4.1.0-SNAPSHOT` jars) |

Install by copying the jar into the openHAB `addons` folder, or through the Community Marketplace.
The Marketplace does not update add-ons by itself: to get a new release, uninstall and reinstall the add-on.

### Versions

Releases are named after their release date, with Git tag `vYYYYMMDD` (e.g. `v20261227`). The jar has a fixed name,
`org.openhab.binding.airthingscloud-5.3.jar`, so the 5.3 link above always gets the newest release. The 5.2 line only
gets occasional backports, built locally and attached to the matching release; its link above points to a fixed
release, so after upgrading openHAB switch to the 5.3 jar. The bundle version is `<openHAB version built against>.YYYYMMDD`, e.g. `5.3.0.20261227` and
`5.2.5.20261227`. SHA-256 checksums are in the release notes. Releases before `v20261227` (`v5.2.5`, `v5.3.0`)
used the old version scheme.

## Channels

Each thing only gets the channels its device has. The Airthings API lists the sensors of every device, and the
binding removes the other channels (and adds back missing ones) when the thing starts. The list is shown as the
thing property `sensors`. For example:

| Device | Channels |
|---|---|
| Wave Mini | `battery`, `temp`, `humidity`, `voc`, `mold` |
| Wave Plus | `battery`, `temp`, `humidity`, `pressure`, `co2`, `voc`, `radonShortTermAvg` |
| View Plus | as Wave Plus, plus `pm1` and `pm25` |

`battery` is always kept: the API reports a battery level but does not list it as a sensor.

| Channel | Type | Unit |
|---|---|---|
| `temp` | Number:Temperature | °C |
| `humidity` | Number:Dimensionless | % |
| `pressure` | Number:Pressure | mbar |
| `co2` | Number:Dimensionless | ppm |
| `voc` | Number:Dimensionless | ppb |
| `radonShortTermAvg` | Number:RadiationSpecificActivity | Bq/m³ |
| `radonLongTermAvg` | Number:RadiationSpecificActivity | Bq/m³ (only if the API lists it) |
| `pm1` | Number:Density | µg/m³ |
| `pm25` | Number:Density | µg/m³ |
| `mold` | Number | mold risk 0–10: below 3 low, 3–5 medium, above 5 high |
| `battery` | Number:Dimensionless | % |

## Building

`pom.xml` uses the openHAB add-ons reactor as its parent, so it only builds inside an
[openhab-addons](https://github.com/openhab/openhab-addons) checkout. `build.sh` takes care of that: it clones
openhab-addons at the openHAB version in `pom.xml` (`5.3.0`) next to this repository, copies the bundle in, runs the
Maven build with all openHAB checks, and leaves the jars and a `SHA256SUMS` file in `target/`.

```
./build.sh             # bundle version 5.3.0.<today>
./build.sh 20261228    # bundle version 5.3.0.20261228
```

Requires Java 21. Formatting is checked, not fixed: if the build fails on spotless, fix the code here and rebuild.
Development happens on `main` in this repository. The `airthingscloud-5.3` branch in
https://github.com/jhoekstra/openhab-addons is no longer updated and is kept for a later contribution to openHAB.

## Releasing

GitHub Actions (`.github/workflows/build.yml`) builds every push and pull request to `main`; the jars are attached to
the run as an artifact. To release:

1. Add a changelog entry below and push it to `main`.
2. Tag the commit with the release date and push the tag:
   `git tag v20261228 && git push origin v20261228`
3. The workflow builds Bundle-Version `5.3.0.20261228` and creates a **draft** release with the jar, the sources
   jar, `SHA256SUMS` and the checksums in the notes. The jars get a signed build provenance attestation; anyone can
   check a downloaded jar with
   `gh attestation verify org.openhab.binding.airthingscloud-5.3.jar --repo jhoekstra/org.openhab.binding.airthingscloud`.
4. Fill in "What's new" in the draft and click "Publish release". Only then does the Marketplace link switch.
5. Add the changelog entry to the 5.3 Marketplace post.

A test build without a release: Actions → Build → "Run workflow", optionally with a date.

## Changelog

### 20261228 (bundle versions 5.3.0.20261228 and 5.2.5.20261228)
- New channel `mold` (Wave Mini): the mold risk index the Airthings API reports. Existing Wave Mini things get the
  channel automatically after updating.
- Backported to 5.2: the 5.2 jar was added to this release afterwards (built locally, so without build provenance).

### 20261227 (bundle versions 5.3.0.20261227 and 5.2.5.20261227)
- Channels follow the sensors each device has: no more empty CO2, pressure, radon or PM channels on a Wave Mini,
  or PM channels on a Wave Plus. `radonLongTermAvg` is removed on devices that don't list it, which is currently
  all of them. Items linked to removed channels are no longer updated and can be deleted.
- Sensor list shown as the thing property `sensors`
- Date-based versions and one jar per openHAB line with a fixed name, so the Marketplace always installs the latest
  release
- First 5.2 release since 5.2.5: includes all of the above

### 5.3.0
- Ported to openHAB 5.3 (Jetty 12 HTTP client API)

### 5.2.5
- Builds and runs on openHAB 5.2 (no `HttpService`, `removeOlderResults(Instant, …)`)
- OAuth client is released on dispose, so editing the bridge configuration no longer breaks it
- Things go ONLINE only after a successful fetch; REFRESH is answered from cached values
- HTTP status checks, one retry on an expired token (401) and one on a dropped connection
- Discovery with `deviceId` as representation property (no duplicate inbox entries)
- Unit hints for battery/humidity (%), CO2 (ppm), VOC (ppb) and PM (µg/m³)

## Credits

Originally written by Frieso Aeschbacher for openHAB 4.1; ported to openHAB 5.x with his permission.

## License

Eclipse Public License 2.0 (EPL-2.0), see [LICENSE](LICENSE), the same license as openHAB itself.
