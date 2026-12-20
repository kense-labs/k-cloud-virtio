import std;
import cloud_virtio from "..";

fn main() {
    let ok = cloud_virtio::describe_queue(16, 15, 4096);
    assert(ok.ok && ok.mask == 15 && ok.next_idx == 0);

    let bad = cloud_virtio::describe_queue(12, 0, 4096);
    assert(!bad.ok && bad.rc == 1);
    assert(cloud_virtio::virtio_diagnostic(bad.rc) == "queue_size_not_power_of_two");
    print("E2E OK");
}
