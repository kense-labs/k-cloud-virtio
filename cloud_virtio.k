namespace cloud_virtio;

import std;
import .internal.cloud_virtio_core;

struct QueueDesc {
    ok:       bool = false,
    rc:       i64  = 0,
    mask:     i64  = 0,
    next_idx: i64  = 0,
}

inline fn virtio_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "queue_size_not_power_of_two"; }
    if rc == 2 { return "descriptor_index_or_len_invalid"; }
    return "unknown_error";
}

inline fn describe_queue(qsize: i64, desc_idx: i64, buf_len: i64) -> QueueDesc {
    if !cloud_virtio_core::is_pow2(qsize) || qsize < 2 || qsize > 1024 {
        return QueueDesc { ok: false, rc: 1, .. };
    }
    if desc_idx < 0 || desc_idx >= qsize || buf_len <= 0 {
        return QueueDesc { ok: false, rc: 2, .. };
    }
    let mask = qsize - 1;
    return QueueDesc { ok: true, rc: 0, mask: mask, next_idx: (desc_idx + 1) & mask };
}
