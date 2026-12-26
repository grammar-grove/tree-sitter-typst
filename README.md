# tree-sitter-typst

[![CI](https://github.com/grammar-grove/tree-sitter-typst/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-typst/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for Typst, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [uben0/tree-sitter-typst](https://github.com/uben0/tree-sitter-typst) and detached from its fork network. Upstream changes are
merged in by hand; the [polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

- Nesting is limited: the parser keeps one entry per open content block, markup delimiter, heading level and list
  indentation in Tree-sitter's 1024-byte scanner state, at most 1024 of each. Deeper input is a parse error.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained. The inputs in `test/corpus/typst.scm` come from the test
suite of [Typst](https://github.com/typst/typst) and remain under the [Apache License 2.0](test/LICENSE-APACHE); see
[test/NOTICE](test/NOTICE).
