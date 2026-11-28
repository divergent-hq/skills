---
name: divergent-assets
description: "Use when you put local files into Divergent (images, videos, audio, PDFs, a folder or library of assets) or add Library references and collections (attach_file, upload_url, create_reference, create_references, attach_reference_file, save_collection, collection_add). How to upload, how to avoid duplicates, and how to read a file back."
---

# Divergent assets and references

Files live on records. A file on a record is an asset. Its stored file is an artifact, with an `artifact_id`. You name the `artifact_id` in a decision option to show the file to the person.

## Upload a local file

First pick the record that the file belongs to (an idea, a reference). Then:

- **Small file** (under `inline_limit_bytes` in `capabilities`): `attach_file` with `record_id`, `filename`, `base64_content` and a new `request_id`.
- **Large file** (up to `upload_limit_bytes`): send the raw bytes with an HTTP POST to `upload_url` from `capabilities`. Put the record id and the file name into the URL. Send the bearer token of your MCP connection in the `Authorization` header and a new id in `x-request-id`:

  ```sh
  curl --fail -X POST \
    -H "Authorization: Bearer $DIVERGENT_TOKEN" \
    -H "x-request-id: $(uuidgen)" \
    --data-binary @render.mp4 \
    "<upload_url with {record_id} and {filename} filled in>"
  ```

  Read the token from the environment or a file. Never write it into the command text (see `divergent-keys`).
- Keep the `artifact_id` from the answer. Use it in decision options and outcomes.
- Why: the person sees the file itself in the card, not a description of it.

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
