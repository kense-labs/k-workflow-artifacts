namespace workflow_artifacts_core;

import std;

inline fn safe_artifact_name(s: const u8[:]) -> bool {
    if s.len == 0 || s.len > 64 { return false; }
    for i in 0..s.len {
        let b = s[i];
        if b == 47 || b == 92 || b == 58 || b == 42 || b == 63 { return false; }
    }
    return true;
}
