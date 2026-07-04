---
type: Reference
title: HMAC-SHA256 authentication
description: How ss_server signs each SoaringSpot API request with a per-request HMAC-SHA256 Authorization header.
tags: [domain, auth, hmac, security]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Every request to the [SoaringSpot v1 API](/datasources/soaringspot-api.md) is
signed with HMAC-SHA256, built fresh per request by
[ss_server](/modules/ss-server.md)'s `_auth_header`.

# Header format

```
Authorization: http://api.soaringspot.com/v1/hmac/v1
  ClientID="<client_id>", Signature="<sig>", Nonce="<nonce>", Created="<ISO-UTC>"
```

# Signature

```
message   = nonce + created + client_id
Signature = base64( HMAC-SHA256( secret, message ) )
```

* **Nonce** — `base64(os.urandom(36))`, fresh per request (the API requires
  > 16 bytes). A separate `_make_nonce` helper of printable-ASCII characters also
  exists in the module.
* **Created** — a UTC timestamp `YYYY-MM-DDTHH:MM:SSZ`, computed per request
  because the API rejects stale ones (currently via the deprecated
  `datetime.utcnow()`).

# Clock skew

Requests more than **±5 minutes** off the server's clock are rejected. Diagnose
drift with [get_server_time](/tools/get-server-time.md), which reads the
`X-Server-Time` header from the API's `/time` endpoint.

# Citations

[1] [ss_server.py — _auth_header](/ss_server.py)
[2] [README.md — Authentication details](/README.md)
