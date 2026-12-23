load("@rules_nvim//nvim:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "bazel",
    srcs = glob(["*.lua"]),
    lua_path_root = "//lua:lua_path_root",
    visibility = [
        "//lua:__subpackages__",
        "//test:__subpackages__",
    ],
    deps = [
        "//lua/pesto/logger",
        "//lua/pesto/util",
    ],
)
