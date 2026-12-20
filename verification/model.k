import std;
import integration_linear from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let psizes = [0, 50, 100, 101];
    let cursors = [0, 60, 100];
    for pi in 4 {
        for ci in 3 {
            for lim429 in 2 {
                let st = if lim429 == 1 { 429 } else { 200 };
                let r = integration_linear::list_issues(100, cursors[ci], psizes[pi], st, 7);
                let valid = psizes[pi] >= 1 && psizes[pi] <= 100;
                let exp = valid && lim429 == 0;
                let post = if exp {
                    r.rc == 0 && r.has_next_page == (cursors[ci] + r.items < 100) && r.retry_after_sec == 0
                } else if valid && lim429 == 1 {
                    r.rc == 2 && r.retry_after_sec == 7
                } else {
                    r.rc == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
