---
name: divergent-assets
description: "Use when you put local files into Divergent (images, videos, audio, PDFs, a folder or library of assets) or add Library references and collections (attach_file, upload_url, create_reference, create_references, attach_reference_file, save_collection, collection_add). How to upload, how to avoid duplicates, and how to read a file back."
---

# Divergent assets and references

Files live on records. A file on a record is an asset. Its stored file is an artifact, with an `artifact_id`. You name the `artifact_id` in a decision option to show the file to the person.

## Upload a local file

First pick the record that the file belongs to (an idea, a reference). Then:

- **Up to `inline_limit_bytes`** (in `capabilities`): use `attach_file` with `record_id`, `filename`, `base64_content` and a new `request_id`.
- **Larger files: ask the person.** Tell them the file name and size, and ask them to upload it in Divergent. Then read the file's id with `get_idea` (its latest assets).
  Why: a large file goes by HTTP POST to `upload_url`, and that call needs the bearer token of your MCP connection. Most agents cannot read that token. Use the HTTP path only when the person gives you a token route.
- The answer of an upload has `id` and `kind: "artifact"`. That `id` is the artifact id. Use it as `artifact_id` in decision options and outcomes.
  Why: the person sees the file itself in the card, not a description of it.

### The HTTP upload, when you have a token

`upload_url` is a template: `<host>/uploads/{record_id}?filename={filename}`. The record id replaces `{record_id}` in the path. The file name, URL-encoded, replaces `{filename}` in the query. Use the host exactly as `upload_url` gives it. For example, for record `0193ab` and the file `cover a.png`:

```
<host>/uploads/0193ab?filename=cover%20a.png
```

POST the raw bytes. Send the token in the `Authorization: Bearer` header and a new id in `x-request-id`. Read the token from where it is stored. Never write it into the command text (see `divergent-keys`).

## Upload a library of files

1. List the files. Skip files that are not part of the work (caches, drafts, system files).
2. Upload each file to its record, one call per file, each with its own `request_id`.
3. When a retry is needed, send the same `request_id` again.
   Why: the same `request_id` returns the first result and makes no second copy.
4. Group the files in a Library collection when the person will reuse them: `save_collection` to make it, then `collection_add` with `member_kind: "asset"`.
5. Report the count uploaded, the count skipped with the reason, and the collection link.

## References

A reference is a Library item from a URL: a post, a video or a page that work learns from.

- Check first: `list_references` with `reference_url`. The same URL is the same reference.
- One URL: `create_reference` with `url`, `platform` (instagram, tiktok, youtube, x and so on) and a `request_id`. Send `session` and `environment`.
- Many URLs: `create_references`, at most 50 rows per call. A bad row never fails the others. Read the `status` of each row.
- Add what you know: `update_reference` sets the creator, caption, tags and transcript. It fills empty fields only, unless you send `overwrite: true`.
- Make the video the reference's own: upload it to the reference (its id is the `record_id`), then `attach_reference_file` with that `artifact_id`.
- Do not scrape a platform unless the person asked and the platform's terms allow it.
  Why: a scrape can lock or ban the account it runs under.

## Read a file back

`read_artifact` with the `artifact_id`. A small text file comes back inline. Other files come back as a private download URL and a checksum. Do not share the download URL outside the workspace.
