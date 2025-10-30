# Lithos

An embedded, single-file key-value store for OCaml, inspired by BoltDB and LMDB.
It offers ACID transactions, B-tree–backed pages, and copy-on-write MVCC with a minimal API.

## Development

```sh
opam switch create lithos 5.3.0
eval $(opam env)

opam install dune alcotest checkseum fmt logs cmdliner
```
