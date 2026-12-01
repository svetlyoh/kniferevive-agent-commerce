# Listing videos

Use the supplied original item video through the native ListLab video control. It is separate from the cover/gallery photos. Inspect the current editor for hosting availability, accepted formats, size and duration limits and how many videos it supports. Source inspected December 1 accepted MP4, WebM and MOV with a cap no greater than 100 MB or the host upload limit; the live controls are authoritative. Do not impose Social Hub's distribution constraints on a listing video.

For API-capable integrations the observed authenticated route is POST `/wp-json/kniferevive/v1/media/video`, multipart `file`. Upload success returns a video attachment but does not by itself associate it with a saved listing. Use the live writer contract/native video picker to associate it; never treat an image-upload response as a video attachment or guess a writable field name.

Keep a private source-file-to-attachment mapping, size and optional hash. On a lost response, reconcile the upload/association before retrying. Preserve an existing video unless replacement is requested. If several supplied clips exceed the current control's supported count, ask which one to use rather than discarding or editing clips silently. Do not add unrelated clips to the photo gallery.

If compatibility requires conversion and local FFmpeg is available, make a compatible copy while preserving the original, visual orientation/proportions and material evidence. Do not crop defects, remove audio, rotate a landscape clip sideways, add branding or enable a remote converter as an incidental upload repair. Obtain a choice when fulfilling a duration limit would remove content. Conversion is optional; a missing converter should not block saving other draft fields.

After association and save, reopen the same website draft and verify attachment identity, thumbnail/player, processing status and playback when available. Report queued media processing as pending rather than claiming the video is ready. If hosting rejects uploads, keep the draft/photos and explain the exact video blocker; do not publish to YouTube or another external service as a workaround.
