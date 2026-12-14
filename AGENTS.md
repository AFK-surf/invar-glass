# Working on Invar Glass

Preserve the public APIs and tests of glass, lg, kit and lg_pages. Keep the components portable across native and wasm32 targets. Use the catalog in packages/lg when composing controls and the recipes in packages/lg_pages for page layouts.

Declare shared dependencies in the root pion.toml and inherit them in each member. Update all Invar dependencies to one full commit ID together, regenerate pion.lock with the pinned compiler and update the README.

Run scripts/gates.sh before committing. Keep private addresses, employee email addresses, machine names and local paths out of published files and commit messages. Preserve upstream attribution in NOTICE.
