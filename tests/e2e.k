import std;
import workflow_artifacts from "..";

fn main() {
    let ok = workflow_artifacts::publish_artifact("dist-linux", 1024, 4096, 14);
    assert(ok.ok && ok.retention_days == 14 && ok.size_bytes == 1024);

    let bad = workflow_artifacts::publish_artifact("dist", 100, 4096, 0);
    assert(!bad.ok && bad.rc == 2);
    assert(workflow_artifacts::artifacts_diagnostic(bad.rc) == "invalid_retention_days");
    assert(workflow_artifacts::artifacts_diagnostic(3) == "artifact_size_out_of_bounds");
    assert(workflow_artifacts::artifacts_diagnostic(99) == "unknown_error");
    let e1 = workflow_artifacts::publish_artifact("", 100, 4096, 14);
    assert(!e1.ok && e1.rc == 1);
    let e3 = workflow_artifacts::publish_artifact("dist", 5000, 4096, 14);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
