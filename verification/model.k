import std;
import cloud_virtio from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let qsizes: i64[5] = [1, 4, 6, 8, 2048];
    let idxs:   i64[3] = [0, 3, 5];
    for qi in 0..5 {
        for ii in 0..3 {
            for bl in 0..2 {
                let qs = qsizes[qi];
                let di = idxs[ii];
                let len = bl * 64;
                let pow_ok = qs == 4 || qs == 8;
                let exp = pow_ok && di < qs && len > 0;
                let r = cloud_virtio::describe_queue(qs, di, len);
                let post = if exp {
                    r.rc == 0 && r.mask == qs - 1 && r.next_idx == ((di + 1) & (qs - 1))
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
