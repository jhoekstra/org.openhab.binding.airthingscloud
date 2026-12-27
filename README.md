# Airthings Cloud binding for openHAB: 5.2 branch

This branch holds the openHAB **5.2** (Jetty 9) version of the binding. Documentation, channels, version scheme and
changelog are in the README on the [`main` branch](https://github.com/jhoekstra/org.openhab.binding.airthingscloud).

## Download

Get `org.openhab.binding.airthingscloud-5.2.jar` from the
[latest release](https://github.com/jhoekstra/org.openhab.binding.airthingscloud/releases/latest/download/org.openhab.binding.airthingscloud-5.2.jar),
or install it through the Community Marketplace.

The jars in this branch are historical:

| Jar | openHAB version |
|-----|-----------------|
| `org.openhab.binding.airthingscloud-5.2.5.jar` | 5.2.x, release `v5.2.5` |
| `org.openhab.binding.airthingscloud-4.1.0-SNAPSHOT.jar` | 4.1 (original version) |

## Source

`pom.xml` and `src/` are the current 5.2 version of the binding. The pom uses the openHAB add-ons reactor as its
parent, so it builds from within an [openhab-addons](https://github.com/openhab/openhab-addons) checkout;
development happens on the `airthingscloud-5.2` branch of https://github.com/jhoekstra/openhab-addons:

```
./mvnw -B spotless:apply clean install -pl :org.openhab.binding.airthingscloud
```

## Credits

Originally written by Frieso Aeschbacher for openHAB 4.1; ported to openHAB 5.x with his permission.

## License

Eclipse Public License 2.0 (EPL-2.0), see [LICENSE](LICENSE), the same license as openHAB itself.
