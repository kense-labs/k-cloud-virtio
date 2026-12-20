import std;
import cloud_virtio from "..";

fn main() {
    let ok = cloud_virtio::describe_queue(16, 15, 4096);
    assert(ok.ok && ok.mask == 15 && ok.next_idx == 0);

    let bad = cloud_virtio::describe_queue(12, 0, 4096);
    assert(!bad.ok && bad.rc == 1);
    assert(cloud_virtio::virtio_diagnostic(bad.rc) == "queue_size_not_power_of_two");
    assert(cloud_virtio::virtio_diagnostic(2) == "descriptor_index_or_len_invalid");
    assert(cloud_virtio::virtio_diagnostic(99) == "unknown_error");
    let e2 = cloud_virtio::describe_queue(16, 16, 4096);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
