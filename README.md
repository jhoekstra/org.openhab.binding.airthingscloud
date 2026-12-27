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
| 5.3 and later (Jetty 12) | [latest release](https://github.com/jhoekstra/org.openhab.binding.airthingscloud/releases/latest/download/org.openhab.binding.airthingscloud.jar) | `main` branch |
| 5.2.x (Jetty 9) | [`v5.2.5`](https://github.com/jhoekstra/org.openhab.binding.airthingscloud/releases/tag/v5.2.5) | `5.2.x` branch (maintenance only) |
| 4.1 | original version | `5.2.x` branch history (`4.1.0-SNAPSHOT` jars) |

Install by copying the jar into the openHAB `addons` folder, or through the Community Marketplace.
The Marketplace does not update add-ons by itself: to get a new release, uninstall and reinstall the add-on.

### Versions

Releases for openHAB 5.3 and later are named after their release date. The Git tag is `vYYYYMMDD` (e.g.
`v20261227`) and the bundle version is `5.3.0.YYYYMMDD`, where `5.3.0` is the openHAB version it is built against.
The jar is always called `org.openhab.binding.airthingscloud.jar`, so the link above always gets the newest
release. SHA-256 checksums are in the release notes.

## Channels

Each thing only gets the channels its device has. The Airthings API lists the sensors of every device, and the
binding removes the other channels (and adds back missing ones) when the thing starts. The list is shown as the
thing property `sensors`. For example:

| Device | Channels |
|---|---|
| Wave Mini | `battery`, `temp`, `humidity`, `voc` |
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
| `battery` | Number:Dimensionless | % |

## Building

`pom.xml` uses the openHAB add-ons reactor as its parent, so it builds from within an
[openhab-addons](https://github.com/openhab/openhab-addons) checkout. Development happens in
https://github.com/jhoekstra/openhab-addons:

| Branch | Based on | Produces |
|---|---|---|
| `airthingscloud-5.3` | tag `5.3.0` | the 5.3+ jar (this repository's `main`) |
| `airthingscloud-5.2` | tag `5.2.5` | the 5.2 jar (this repository's `5.2.x`) |

```
./mvnw -B spotless:apply clean install -pl :org.openhab.binding.airthingscloud
```

For a release, set the `airthingscloud.release` property in `pom.xml` to the release date first. The Maven
`<version>` must stay equal to the parent's, or the openHAB code checks fail.

## Changelog

### 20261227 (bundle version 5.3.0.20261227)
- Channels follow the sensors each device has: no more empty CO2, pressure, radon or PM channels on a Wave Mini,
  or PM channels on a Wave Plus. `radonLongTermAvg` is removed on devices that don't list it, which is currently
  all of them. Items linked to removed channels are no longer updated and can be deleted.
- Sensor list shown as the thing property `sensors`
- Date-based versions and a fixed jar name, so the Marketplace always installs the latest release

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
