load("@rules_nvim//nvim:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "quickfix",
    srcs = glob(["*.lua"]),
    lua_path_root = "//lua:lua_path_root",
    visibility = [
        "//lua:__subpackages__",
        "//test/spec/unit/runner/quickfix:__subpackages__",
    ],
    deps = [
        "//lua/pesto/bazel",
        "//lua/pesto/logger",
        "//lua/pesto/util",
    ],
)
