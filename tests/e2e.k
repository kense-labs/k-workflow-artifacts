import std;
import workflow_artifacts from "..";

fn main() {
    let ok = workflow_artifacts::publish_artifact("dist-linux", 1024, 4096, 14);
    assert(ok.ok && ok.retention_days == 14 && ok.size_bytes == 1024);

    let bad = workflow_artifacts::publish_artifact("dist", 100, 4096, 0);
    assert(!bad.ok && bad.rc == 2);
    assert(workflow_artifacts::artifacts_diagnostic(bad.rc) == "invalid_retention_days");
    print("E2E OK");
}
