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
| 5.3 and later (Jetty 12) | `v5.3.x` | `main` branch |
| 5.2.x (Jetty 9) | [`v5.2.5`](https://github.com/jhoekstra/org.openhab.binding.airthingscloud/releases/tag/v5.2.5) | `5.2.x` branch (maintenance only) |
| 4.1 | original version | `5.2.x` branch history (`4.1.0-SNAPSHOT` jars) |

Install by copying the jar into the openHAB `addons` folder, or through the Community Marketplace.

## Channels

| Channel | Type | Unit |
|---|---|---|
| `temp` | Number:Temperature | °C |
| `humidity` | Number:Dimensionless | % |
| `pressure` | Number:Pressure | mbar |
| `co2` | Number:Dimensionless | ppm |
| `voc` | Number:Dimensionless | ppb |
| `radonShortTermAvg` | Number:RadiationSpecificActivity | Bq/m³ |
| `radonLongTermAvg` | Number:RadiationSpecificActivity | Bq/m³ |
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

## Changelog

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
