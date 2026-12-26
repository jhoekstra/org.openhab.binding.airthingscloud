# Airthings Cloud binding for openHAB

Reads Airthings devices (Wave Plus, View, Mini, ...) through the Airthings consumer cloud API
(`ext-api.airthings.com`) using OAuth2 client credentials.

## Releases in this repository

| Jar | openHAB version |
|-----|-----------------|
| `org.openhab.binding.airthingscloud-5.2.5.jar` | 5.2.x (Jetty 9) |
| `org.openhab.binding.airthingscloud-4.1.0-SNAPSHOT.jar` | 4.1 (original version) |

Install by copying the jar into the openHAB `addons` folder.

## Source

`pom.xml` and `src/` are the 5.2.5 version of the binding. The pom uses the openHAB add-ons
reactor as its parent, so it builds from within an
[openhab-addons](https://github.com/openhab/openhab-addons) checkout; development happens on the
`airthingscloud-5.2` branch of https://github.com/jhoekstra/openhab-addons:

```
./mvnw -B spotless:apply clean install -pl :org.openhab.binding.airthingscloud
```

### Changes since 4.1

- Builds and runs on openHAB 5.2.5 (no `HttpService`, `removeOlderResults(Instant, …)`).
- OAuth client is released on dispose, so editing the bridge configuration no longer breaks it.
- Things go ONLINE only after a successful fetch; REFRESH is answered from cached values.
- HTTP status checks, one retry on an expired token (401) and one on a dropped connection.
- Discovery with `deviceId` as representation property (no duplicate inbox entries).
- Unit hints for battery/humidity (%), CO2 (ppm), VOC (ppb) and PM (µg/m³).

## Credits

Originally written by Frieso Aeschbacher for openHAB 4.1; ported to openHAB 5.x with his permission.

## License

Eclipse Public License 2.0 (EPL-2.0), see [LICENSE](LICENSE), the same license as openHAB itself.
