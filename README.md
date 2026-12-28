# Airthings Cloud binding for openHAB: 5.2 branch

This branch holds the openHAB **5.2** (Jetty 9) version of the binding. Documentation, channels, version scheme and
changelog are in the README on the [`main` branch](https://github.com/jhoekstra/org.openhab.binding.airthingscloud).

The 5.2 line only gets occasional backports from `main`, attached to the matching release. After upgrading
openHAB, use the 5.3 jar from `main`.

## Download

Get `org.openhab.binding.airthingscloud-5.2.jar` from
[release v20261228](https://github.com/jhoekstra/org.openhab.binding.airthingscloud/releases/download/v20261228/org.openhab.binding.airthingscloud-5.2.jar)
(SHA-256 `0cd551a1aff0c4838d364f85fdffa30e1699ae26b07476fad6ab758db91a3078`, bundle version `5.2.5.20261228`),
or install it through the Community Marketplace. It adds the `mold` channel for the Wave Mini.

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
