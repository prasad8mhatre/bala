# Agent CLI Rules

1. **One command registry**: define command names, argument schemas, examples, and safety levels (`ReadOnly`, `Write`, `Destructive`) once so `--help` and `<slug> mcp` (`tools/list`) never drift.
2. **Short IDs**: display 8-character UUID prefixes (`3f2a91c0`) and accept any unique prefix on input. On ambiguity or miss, print how to recover: `error: no item matching '3f2a'. Run '<slug> items list'`.
3. **Destructive guard**: without `--yes`, destructive commands (`delete`, `clear`) return a dry-run preview of what would be removed and exit `2`.
4. **Pagination**: list commands accept `--limit` (default 50) and `--offset` (default 0) and include `total` in `--json` output.
5. **Test isolation**: always honor `APP_SOCKET=/tmp/...` alongside `APP_STORE=/tmp/...` so automated tests never talk to the user's running desktop session.
