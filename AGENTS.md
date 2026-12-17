# S3 object storage plugin

Type `storage`. Keeps the store's media and product files in any S3-compatible service: AWS S3,
Cloudflare R2, Hetzner Object Storage, DigitalOcean Spaces or MinIO.

- `upload_object` signs a `PUT` with AWS Signature V4 (pure Rust, no SDK) and returns the public URL
  (`public_base_url` + key). The request goes to `endpoint/bucket/key` (path style), so the endpoint
  never carries the bucket name.
- `delete_object` signs a `DELETE` for the same path.
- `endpoint` and `public_base_url` must start with `https://` (or `http://` for a local MinIO). The
  core refuses a URL without a scheme with "invalid or unsupported URL".
- On path-style services (Hetzner, MinIO) `public_base_url` ends with the bucket name, otherwise the
  object is saved but the link is broken.
- The secret access key is a `secret` field: the core stores it encrypted. Never log it, never put
  it in an error message.
- Outbound hosts are listed in `permissions` in `manifest.json`. A new S3 provider needs its host
  pattern added there.
- The package is built with Docker only: `./build.sh` writes `dist/s3-storage.oxid`. A tag `vX.Y.Z`
  must match `version` in `manifest.json`; the CI publishes the release.
