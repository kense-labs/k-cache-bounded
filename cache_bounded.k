namespace cache_bounded;

import std;

struct Entry { key: i64 = 0, value: i64 = 0, weight: i64 = 0 }
struct Cache { cap: i64, used: i64 = 0, n: i64 = 0, rows: Entry[128] = [Entry { .. }; 128] }
fn remove_at(c: Cache&, i: i64) { c.used -= c.rows[i].weight; c.n -= 1; for j in i..c.n { c.rows[j] = c.rows[j + 1]; } }
fn put_weighted(c: Cache&, key: i64, value: i64, weight: i64) -> bool {
    if weight <= 0 || weight > c.cap { return false; }
    for i in c.n { if c.rows[i].key == key { remove_at(c, i); break; } }
    while c.used > c.cap - weight || c.n == 128 { remove_at(c, 0); }
    c.rows[c.n] = Entry { key, value, weight }; c.n += 1; c.used += weight; return true;
}
fn get(c: Cache&, key: i64) -> i64, bool {
    for i in c.n { if c.rows[i].key == key { let e = c.rows[i]; put_weighted(c, key, e.value, e.weight); return e.value, true; } }
    return 0, false;
}
