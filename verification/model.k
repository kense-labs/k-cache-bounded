import std;
import cache_bounded from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 80 { let cap = i / 10 + 1; var c = cache_bounded::Cache { cap, .. }; cache_bounded::put_weighted(c, 1, 10, 1);
        let n = i % 10; let ok = cache_bounded::put_weighted(c, 2, 20, n);
        law(i, n > 0 && n <= cap, ok, if ok { c.used == min(cap, n + 1) && c.rows[c.n - 1].key == 2 } else { c.used == 1 && c.n == 1 && c.rows[0].key == 1 }); }
}
