# Stable smoke test — assert on the contract (exit code, version shape, a
# parsed result), never on help/version prose.
GOOSE = "goose.exe" if ocx.target_platform.os == ocx.os.Windows else "goose"

# Hermetic env: goose writes a log file on EVERY invocation (even --version)
# and resolves config/data/state dirs from HOME / XDG_* (APPDATA on Windows).
# Point all of them at scratch so nothing lands in the runner's real home.
# GOOSE_DISABLE_KEYRING / GOOSE_TELEMETRY_OFF are belt and braces: validate and
# --version were measured opening zero sockets and never touching a keyring.
ocx.mkdir("home")
HOME = ocx.scratch_root + "/home"
ENV = {
    "HOME": HOME,
    "USERPROFILE": HOME,
    "APPDATA": HOME + "/appdata",
    "LOCALAPPDATA": HOME + "/localappdata",
    "XDG_CONFIG_HOME": HOME + "/config",
    "XDG_DATA_HOME": HOME + "/data",
    "XDG_STATE_HOME": HOME + "/state",
    "XDG_CACHE_HOME": HOME + "/cache",
    "GOOSE_DISABLE_KEYRING": "1",
    "GOOSE_TELEMETRY_OFF": "1",
}

# Tier 1 + 2: liveness + version SHAPE (not the exact version).
r_version = ocx.run(GOOSE, "--version", env=ENV, stdin="")
expect.ok(r_version)
expect.matches(r_version.stdout, r"\d+\.\d+\.\d+")

# Tier 3: `recipe validate` parses the recipe and cross-checks that every
# `{{ template }}` variable is a declared parameter. Offline, no LLM, no
# credentials.
ocx.write_file("good.yaml", """version: "1.0.0"
title: Smoke recipe
description: Offline validation fixture
instructions: Say hello.
prompt: Hello {{ name }}
parameters:
  - key: name
    input_type: string
    requirement: required
    description: Who to greet
""")
r_good = ocx.run(GOOSE, "recipe", "validate", "good.yaml", env=ENV, stdin="")
expect.ok(r_good)

# Negative control: the same recipe without the parameter declaration must be
# rejected, naming the undeclared variable — proves the validator really ran
# rather than exiting 0 unconditionally.
ocx.write_file("bad.yaml", """version: "1.0.0"
title: Undeclared parameter
description: Template variable with no parameter definition
instructions: Say hello.
prompt: Hello {{ name }}
""")
r_bad = ocx.run(GOOSE, "recipe", "validate", "bad.yaml", env=ENV, stdin="")
expect.ne(r_bad.exit_code, 0)
expect.contains(r_bad.stdout + r_bad.stderr, "name")
