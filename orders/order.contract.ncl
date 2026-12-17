# The installed `orders/order.contract.ncl` copy is managed by Blend; do not edit it.
# Refresh compatible installed copies with: blend init (or a non-dry-run blend sync).
# Apply breaking contract upgrades with: blend init --upgrade.

{
  contract_version = 4,

  Format = std.contract.from_predicate (fun x =>
    std.is_string x &&
    std.array.elem x ["toml", "json", "jsonc", "git_config", "yaml", "space_pair_lines", "space_record_lines", "equals_record_lines", "plaintext"]
  ),

  SandboxMode = std.contract.from_predicate (fun x =>
    std.is_string x &&
    std.array.elem x ["prefer", "force", "never"]
  ),

  ResourceKind = std.contract.from_predicate (fun x =>
    std.is_string x && std.array.elem x ["content", "symlink", "directory"]
  ),

  WhenCondition = {
    os | Array String | optional,
    arch | Array String | optional,
    hostname | Array String | optional,
  },

  # Individual file/folder entry
  FileEntry = {
    kind | ResourceKind | optional,           # content (default), symlink, or directory
    link_to | String | optional,        # Exact literal symlink destination
    name | String | optional,           # Destination filename (defaults to from_file)
    from_file | String | optional,      # External file/folder to copy (plaintext mode)
    from_config | Dyn | optional,       # Inline structured config data
    prefix | Array String | optional,   # Destination prefixes (overrides global)
    format | Format | optional,         # Override format (inferred from name if omitted)
    ignore | Array String | optional,   # Legacy compatibility; prefer resolution primitives
    when | WhenCondition | optional,    # Per-file condition
    exclude | Array String | optional,  # Glob patterns to skip in from_file directories
    local | String | optional,          # Local overlay directory (from_file directories only)
    immutable | Bool | optional,        # Set OS immutable flag after deploying
    mode | String | optional,           # Unix file/directory mode as four octal digits, for example "0600"
  },

  OrderMeta = {
    files | Array FileEntry | optional,
    prefix | Array String | optional,   # Default prefix for all files
    when | WhenCondition | optional,    # Global condition
    ignore | Array String | optional,   # Legacy compatibility; prefer resolution primitives
    with_target_only | default | not_exported = fun policy value =>
      let selected_policy = policy in
      let selected_value = value in
      'BlendTargetOnly { resolver = selected_policy, value = selected_value },
  },

  Order = {
    blend | OrderMeta,
  },

  # Additional contract for the generated `orders/blend/order.ncl`.
  # Keeps blend's own config from accepting stale or unknown config keys.
  BlendConfig = {
    sandbox | SandboxMode | optional,
  },

  BlendFileEntry = {
    from_config | BlendConfig | optional,
    ..
  },

  BlendOrder = {
    blend | {
      files | Array BlendFileEntry | optional,
      ..
    },
  },

  Metadata = {
    os | String,
    arch | String,
    hostname | String,
    user | String,
    home | String,
    desktop | String | optional,
  },
}
