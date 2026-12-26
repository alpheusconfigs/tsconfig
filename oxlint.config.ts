import { defineConfig } from "@apst/oxlint";
import { IGNORE_PATTERNS_DEFAULT } from "@apst/oxlint/constants/ignore-patterns";
import { commonPreset } from "@apst/oxlint/presets/common";
import { nodePreset } from "@apst/oxlint/presets/node";

export default defineConfig(
    {
        ignorePatterns: [...IGNORE_PATTERNS_DEFAULT, "tests/5/**"],
        options: {
            typeAware: true,
            typeCheck: true,
        },
    },
    [commonPreset(), nodePreset()],
);
