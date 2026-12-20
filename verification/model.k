import std;
import workflow_artifacts from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rets: i64[4] = [0, 1, 90, 91];
    for ni in 0..3 {
        for ri in 0..4 {
            for si in 0..3 {
                let nm = if ni == 0 { "bin-pkg" } else if ni == 1 { "a/b" } else { "" };
                let ret = rets[ri];
                let sz = if si == 0 { 0 } else if si == 1 { 50 } else { 200 };
                let exp = ni == 0 && ret >= 1 && ret <= 90 && sz > 0 && sz <= 100;
                let r = workflow_artifacts::publish_artifact(nm, sz, 100, ret);
                let post = if exp { r.rc == 0 && r.retention_days == ret && r.size_bytes == sz } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
