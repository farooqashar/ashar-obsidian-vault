# Ashar's Obsidian Vault

Personal [Obsidian](https://obsidian.md) vault, mostly web clippings saved for later reference. Changes are committed and pushed from Obsidian by the obsidian-git plugin, and GitHub Actions keep a semantic search index and a reading site in sync with the vault.

## Folder layout

```
Clippings/          Saved web articles, grouped into topic subfolders
_cleanup/           Weekly vault-tidying reports and the shell scripts that applied them
.github/workflows/  Sync jobs that run on push to main
.github/scripts/    ingest_notes.py (chunks notes and upserts them to MongoDB Atlas)
.obsidian/          Obsidian settings and plugin config
```

## How it's used

- **Obsidian plugins:** obsidian-git (auto-commit and push) and Smart Connections (local semantic search; its `.smart-env/` cache is git-ignored).
- **Notes search** (`sync-notes-search.yml`): on every push that changes a note, `ingest_notes.py` splits notes into chunks and upserts them into a MongoDB Atlas collection, where Atlas Automated Embedding (`voyage-4`) embeds them. The `ask_notes` tool in [ashar-mcp](https://github.com/farooqashar/ashar-mcp) searches this index. Needs the `MONGODB_URI` repository secret; skipped when it is not set.
- **Reading site** (`notify-reading-site.yml`): on pushes under `Clippings/`, calls the `DEPLOY_HOOK` build hook so the reading site rebuilds from the latest vault.
- **Cleanup** (`_cleanup/`): dated reports and idempotent `apply-*.sh` scripts that file, rename, and tag loose clippings. The scripts default to a local macOS vault path; set `VAULT` to point them elsewhere.

To preview the chunks the sync would write, without a database:

```bash
python .github/scripts/ingest_notes.py --dry-run
```
