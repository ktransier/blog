---
title: Trail Commons
tagline: Mountain bike trail maps, built on OpenStreetMap.
link: https://trailcommons.app
order: 1
android: https://play.google.com/store/apps/details?id=app.trailcommons.android
ios: https://apps.apple.com/us/app/trail-commons/id6833556723
logo: /images/logos/trail-commons.svg
stack: [Rails, TypeScript, Vite, Swift, Kotlin, Cloudflare Workers]
---

Trail Commons is a mapping interface and editor for OpenStreetMap trail networks. Every network gets a page listing all of its trails by rating, with distance, climb, descent, max grade, an elevation profile and a GPX download for each trail and route.

Anyone signed in with an OpenStreetMap account can add wiki pages, condition reports and photos, and can fix the trails themselves. The built-in editor has line editing, lidar and aerial basemap layers and OSM changeset management, and edits go straight from the browser to OpenStreetMap.

A nightly build on Cloudflare turns OpenStreetMap data into trail, access-road and trailhead files that the site, the iOS app and the Android app all read.
