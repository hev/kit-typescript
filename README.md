# @hevmind/kit-client

The v1 clients target the Kit CLI JSON and peers HTTP v1 contracts at
[Kit d44c8f5](https://github.com/hev/kit/commit/d44c8f5a98bfe7a8200dd5f79b4a567bf4f73ee8).
Use that revision or a compatible build. The clients version independently.
See [kit-go](https://github.com/hev/kit-go) and
[kit-typescript](https://github.com/hev/kit-typescript) for sources.
Before release, use a local Go workspace with `go work use /path/to/kit-go`
or install the tarball from `npm pack` in kit-typescript.

Use Node 20+ or Bun, with a matching `hev` executable and dispatch configured.
After release run `npm install @hevmind/kit-client@1` or
`bun add @hevmind/kit-client@1`. The ESM package includes TypeScript
declarations and has no runtime dependencies.

```ts
import { createClient } from "@hevmind/kit-client"

const kit = createClient({ timeoutMs: 30_000 })
const peers = await kit.peers.list()
const hosts = await kit.dispatch.list()
const threads = await kit.board.list("memos")
const hits = await kit.traces.search("deploy", { since: "7d", limit: 5 })
console.log(peers.length, Object.keys(hosts).length, threads.length, hits.length)
```

Set binary to an executable path, workspace and host to dispatch selectors
and timeoutMs to a positive integer (default 30000 per request).
Set baseURL and token together for HTTP peer list and send. Provide from
as your authorized host/name to send. Register hevd separately with
`await kit.peers.setHost(name, endpoint, token)` via stdin.

Catch KitError and check code for INVALID, TRANSPORT or TIMEOUT.
Errors omit credentials, payloads and raw diagnostics. Treat successful
responses as private. Kit owns Layer storage and hybrid search or uses
Starter Kit files locally. See the [SDK guide](https://github.com/hev/kit/blob/main/docs/sdk.md).

Peer agents can be null and roles can be absent. Check pointers in Go
and use optional chaining in TypeScript. CLI targets include pane IDs
such as `%21` and `lab/%21`. Steering notes travel via stdin, including
literal `-` and text beginning with flags.
