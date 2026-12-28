#!/usr/bin/env bash
# Builds the binding inside a clean openhab-addons checkout of the openHAB version in pom.xml.
# The same script runs in GitHub Actions (.github/workflows/build.yml).
#
# Usage: ./build.sh [YYYYMMDD]
#   YYYYMMDD    release date appended to the bundle version (default: today, UTC)
#   ADDONS_DIR  openhab-addons checkout to build in (default: ../openhab-addons-<version>, cloned if missing).
#               The bundle folder in it is replaced, so don't point this at a checkout you work in.
# Output: target/org.openhab.binding.airthingscloud-<line>.jar, its sources jar and SHA256SUMS
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
bundle=org.openhab.binding.airthingscloud
oh_version=$(sed -n '/<parent>/,/<\/parent>/s:.*<version>\(.*\)</version>.*:\1:p' "$here/pom.xml")
line=${oh_version%.*}
release=${1:-$(date -u +%Y%m%d)}

if [[ ! $release =~ ^[0-9]{8}$ ]]; then
    echo "Release must be a date like 20261228, got '$release'" >&2
    exit 1
fi

addons=${ADDONS_DIR:-$here/../openhab-addons-$oh_version}
if [ ! -d "$addons/.git" ]; then
    git clone --quiet --depth 1 --branch "$oh_version" https://github.com/openhab/openhab-addons.git "$addons"
fi

dest="$addons/bundles/$bundle"
rm -rf "$dest"
mkdir -p "$dest"
cp -r "$here/src" "$here/pom.xml" "$here/NOTICE" "$dest/"
if ! grep -q "<module>$bundle</module>" "$addons/bundles/pom.xml"; then
    sed -i "0,/<modules>/s##<modules>\n    <module>$bundle</module>#" "$addons/bundles/pom.xml"
fi

(cd "$addons" && ./mvnw -B -ntp clean install -pl ":$bundle" -Dairthingscloud.release="$release")

out="$here/target"
mkdir -p "$out"
rm -f "$out"/*.jar "$out/SHA256SUMS"
cp "$dest/target/$bundle-$line.jar" "$dest/target/$bundle-$line-sources.jar" "$out/"

# Check the manifest: bundle version and, for 5.3 and later, the Jetty 12 client
manifest=$(unzip -p "$out/$bundle-$line.jar" META-INF/MANIFEST.MF | tr -d '\r' | sed -e ':a;N;$!ba;s/\n //g')
grep -qx "Bundle-Version: $oh_version.$release" <<<"$manifest" || {
    echo "Unexpected Bundle-Version: $(grep '^Bundle-Version' <<<"$manifest")" >&2
    exit 1
}
if [ "$line" != "5.2" ]; then
    grep -q 'org.eclipse.jetty.client;version="\[12' <<<"$manifest" || {
        echo "Jar does not import the Jetty 12 client" >&2
        exit 1
    }
fi

(cd "$out" && sha256sum "$bundle-$line.jar" "$bundle-$line-sources.jar" >SHA256SUMS)
echo "Built Bundle-Version $oh_version.$release:"
cat "$out/SHA256SUMS"
