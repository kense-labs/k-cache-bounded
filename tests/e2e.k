import std;
import cache_bounded from "..";

fn main() {
    var c = cache_bounded::Cache { 2, .. }; cache_bounded::put_weighted(c, 1, 10, 1); cache_bounded::put_weighted(c, 2, 20, 1); let v, ok = cache_bounded::get(c, 1);
    assert(ok && v == 10 && cache_bounded::put_weighted(c, 3, 30, 1)); let x, found = cache_bounded::get(c, 2); assert(!found && c.used == 2);
    print("E2E OK");
}
