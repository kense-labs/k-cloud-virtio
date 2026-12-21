namespace cloud_virtio_core;

import std;

inline fn is_pow2(n: i64) -> bool {
    return n > 0 && (n & (n - 1)) == 0;
}
