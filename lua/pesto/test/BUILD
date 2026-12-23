load("@rules_nvim//nvim:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "test",
    srcs = glob(["*.lua"]),
    lua_path_root = "//lua:lua_path_root",
    visibility = [
        "//lua:__subpackages__",
        "//test:__subpackages__",
    ],
    deps = [
        "//lua/pesto/util",
        "@rules_nvim//nvim/lua/rules_nvim/rlocation",
        "@rules_nvim//nvim/lua/rules_nvim/test/suite",
    ],
)
