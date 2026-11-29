---
name: divergent-keys
description: "Use when an API key, token or secret must reach Divergent, or when you call a vendor through a stored key (submit_integration_key, list_integration_connections, run_integration). A key is never pasted into chat or printed. Read it from the local environment or a file and send it only through submit_integration_key."
---

# Divergent keys

Divergent stores vendor keys encrypted. Agents use a stored key through Divergent and never see it again.

## The rules

- **Never paste a key into chat, a comment, a decision, a file or a commit.**
  Why: those places are stored and shared. A key there is a leaked key.
- **Never print a key.** Do not echo it, log it or show it in a command's output. Do not ask the person to paste it to you.
  Why: terminal output and chat history are kept. Anyone who reads them can use the key.
- **Read the key from where it already is**: an environment variable or a local file that the person named.
- **Send it only as the `key` argument of `submit_integration_key`.** Nowhere else.
  Why: Divergent verifies the key, encrypts it, stores it and never echoes it.

## Hand over a key

1. The person starts the import in Divergent ("Import from my agent"). Divergent makes a request for you. Find it with `list_requests`. The result does not show the request's kind. Look for a request whose text names a key, an integration or a vendor. Read its `request_id`. When no request matches, or you are not sure which one it is, ask the person. Do not guess.
2. Find the key locally. Check the environment variable or the file the person named. Check that the value is not empty. Do not show the value.
3. Call `submit_integration_key` with `request_id` and `key`. The request is good for one use and 10 minutes.
4. Report the result without the key: the integration, the detected account and what the key can do.
5. If the request expired, ask the person to start the import again. Do not keep the key in your notes.

When you cannot find the key, tell the person where you looked (the variable names and file paths). Do not ask them to paste the key.

## Use a stored key

- `list_integration_connections` lists the connections you may use: the vendor, the account, what the key can do, and whether writes need approval. It never returns a key.
- `run_integration` calls the vendor through Divergent. Send the vendor path only (for example `/v1/products`), with query values in `params`. Divergent adds the key and logs the call.
- A write on a connection with "ask me before writes" answers `approval_required` and an `approval_id`. Wait for the person to approve. Then call again with the same arguments and the `approval_id`.
  Why: the person decides which vendor writes happen.
- Read the vendor's own docs for its paths. Do not guess a path.
