---
title: Washington Bike Map
tagline: Every bike path in Washington state on one map.
link: https://wabikemap.com
order: 4
logo: /images/logos/washington-bike-map.svg
stack: [Ruby, GeoJSON, MapLibre GL, OpenFreeMap]
---

GIS data for bike infrastructure is scattered across ESRI embeds and PDFs from state, county and city agencies. A Ruby pipeline pulls from each source, normalizes it into one schema and writes a single GeoJSON file, which a MapLibre GL web map renders on an OpenFreeMap basemap. Source data refreshes daily.

The styling follows Seattle DOT's bike map, with separate symbols for paved trails, gravel trails and protected bike lanes so you can tell surfaces apart and find fully separated routes.
