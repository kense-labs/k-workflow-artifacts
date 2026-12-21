namespace workflow_artifacts;

import std;
import .internal.workflow_artifacts_core;

struct ArtifactMeta {
    ok:             bool = false,
    rc:             i64  = 0,
    retention_days: i64  = 0,
    size_bytes:     i64  = 0,
}

inline fn artifacts_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_artifact_name"; }
    if rc == 2 { return "invalid_retention_days"; }
    if rc == 3 { return "artifact_size_out_of_bounds"; }
    return "unknown_error";
}

inline fn publish_artifact(name: const u8[:], size_bytes: i64, max_bytes: i64, retention_days: i64) -> ArtifactMeta {
    if !workflow_artifacts_core::safe_artifact_name(name) {
        return ArtifactMeta { ok: false, rc: 1, .. };
    }
    if retention_days < 1 || retention_days > 90 {
        return ArtifactMeta { ok: false, rc: 2, .. };
    }
    if size_bytes <= 0 || max_bytes <= 0 || size_bytes > max_bytes {
        return ArtifactMeta { ok: false, rc: 3, .. };
    }
    return ArtifactMeta { ok: true, rc: 0, retention_days: retention_days, size_bytes: size_bytes };
}
