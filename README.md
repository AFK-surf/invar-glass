# Invar Glass

A standalone pure-Pion Liquid Glass and classic controls library for [Invar](https://github.com/AFK-surf/invar), alongside its Comma, shadcn and Arc component libraries.

| Package | Contents |
| --- | --- |
| `glass` | Glass surface primitives, decorators and motion |
| `lg` | Apple-style Liquid Glass controls, page shells and JSX components |
| `kit` | Classic controls, layout and overlays |
| `lg_pages` | Showcase pages and tested screen recipes |

See the [component catalog](packages/lg/CATALOG.md) and [screen recipes](packages/lg_pages/src/recipes.pion).

## Use in a Pion project

Replace the placeholder with the full commit ID of the Invar Glass revision you want. Add the packages you use to your consumer's `pion.toml`.

```toml
[dependencies]
lg = { git = "https://github.com/AFK-surf/invar-glass.git", rev = "<invar-glass-commit>", subdir = "packages/lg" }
```

For another package, use its name as the dependency key and its directory under `packages/`. Align direct Invar dependencies with the revision in this workspace's `pion.toml`. This release uses `b322e54237b10d21cd57036c0de679c8cad69d99`.

## License

`kit` is MIT. The manifests for `glass`, `lg` and `lg_pages` specify `MIT AND Apache-2.0`. See [LICENSE](LICENSE), the [Apache license](LICENSES/Apache-2.0.txt) and [attributions](NOTICE).
