import std;
import integration_linear from "..";

fn main() {
    // 01: empty page, middle page, and final page
    let p0 = integration_linear::list_issues(0, 0, 50, 200, 0);
    assert(p0.ok && p0.items == 0 && !p0.has_next_page && p0.next_cursor == -1);
    let p1 = integration_linear::list_issues(120, 0, 100, 200, 0);
    assert(p1.ok && p1.items == 100 && p1.has_next_page && p1.next_cursor == 100);
    let p2 = integration_linear::list_issues(120, 100, 100, 200, 0);
    assert(p2.ok && p2.items == 20 && !p2.has_next_page);

    // 02: diagnostics for page_size=101 and 429 rate limit
    let e1 = integration_linear::list_issues(10, 0, 101, 200, 0);
    assert(!e1.ok && e1.rc == 1 && integration_linear::linear_diagnostic(e1.rc) == "invalid_page_size_or_cursor");
    let e2 = integration_linear::list_issues(10, 0, 10, 429, 25);
    assert(!e2.ok && e2.rc == 2 && e2.retry_after_sec == 25 && integration_linear::linear_diagnostic(e2.rc) == "linear_rate_limited");

    // 03: isolated replay
    let p3 = integration_linear::list_issues(5, 5, 10, 200, 0);
    assert(p3.ok && p3.items == 0 && !p3.has_next_page);
    // diagnostic coverage
    assert(integration_linear::linear_diagnostic(0) == "ok");
    assert(integration_linear::linear_diagnostic(1) == "invalid_page_size_or_cursor");
    assert(integration_linear::linear_diagnostic(2) == "linear_rate_limited");
    assert(integration_linear::linear_diagnostic(99) == "unknown_linear_error");
    assert(integration_linear::linear_diagnostic(-1) == "unknown_linear_error");
    print("E2E OK");
}
