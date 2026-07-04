# Tools

The 24 MCP tools exposed by [ss_server](/modules/ss-server.md). Each (except the
utility tools) is an authenticated `_get` to the [SoaringSpot v1 API](/datasources/soaringspot-api.md).

# Utility

* [set_compname](/tools/set-compname.md) - switch the active competition by loading its credentials.
* [get_credentials](/tools/get-credentials.md) - report the currently loaded client id / secret.
* [list_compnames](/tools/list-compnames.md) - list the competitions this server holds credentials for.
* [get_server_time](/tools/get-server-time.md) - server UTC time, for HMAC clock-skew diagnosis.

# Contests

* [list_contests](/tools/list-contests.md) - search/list competitions with filters and paging.
* [get_contest](/tools/get-contest.md) - full details of one competition.
* [get_contest_classes](/tools/get-contest-classes.md) - all glider classes in a competition.
* [get_contest_downloads](/tools/get-contest-downloads.md) - airspace & waypoint file downloads.
* [get_contest_winners](/tools/get-contest-winners.md) - overall competition winners.

# Classes

* [get_class](/tools/get-class.md) - class details (category, type).
* [get_class_contestants](/tools/get-class-contestants.md) - pilots registered in a class.
* [get_class_results](/tools/get-class-results.md) - cumulative class standings.
* [get_class_tasks](/tools/get-class-tasks.md) - all scored tasks for a class.

# Contestants

* [get_contestant](/tools/get-contestant.md) - individual pilot details.

# Tasks

* [get_tasks](/tools/get-tasks.md) - tasks matching filters (defaults to today).
* [get_task](/tools/get-task.md) - task details (type, status, distance).
* [get_task_points](/tools/get-task-points.md) - turnpoints with observation zones.
* [get_task_results](/tools/get-task-results.md) - daily results per pilot.
* [get_task_download_xml](/tools/get-task-download-xml.md) - task XML for nav devices.
* [get_task_images](/tools/get-task-images.md) - task map images.

# Flights

* [get_flight](/tools/get-flight.md) - IGC flight data/metadata for a result.
* [get_flight_from_url](/tools/get-flight-from-url.md) - flight data from a URL string.

# Locations & Images

* [get_location](/tools/get-location.md) - competition airfield location.
* [get_image](/tools/get-image.md) - image metadata.
