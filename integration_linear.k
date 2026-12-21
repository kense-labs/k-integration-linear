namespace integration_linear;
import std;
import .internal.integration_linear_core;

struct IssuesPage {
    ok:              bool = false,
    rc:              i64  = 0,
    items:           i64  = 0,
    has_next_page:   bool = false,
    next_cursor:     i64  = -1,
    retry_after_sec: i64  = 0,
}

inline fn linear_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_page_size_or_cursor"; }
    if rc == 2 { return "linear_rate_limited"; }
    return "unknown_linear_error";
}

inline fn list_issues(
    total:        i64,
    after_cursor: i64,
    page_size:    i64,
    http_status:  i64,
    retry_after:  i64,
) -> IssuesPage {
    if total < 0 || after_cursor < 0 || after_cursor > total || page_size < 1 || page_size > 100 {
        return IssuesPage { ok: false, rc: 1, .. };
    }
    if http_status == 429 {
        let w = if retry_after > 0 { retry_after } else { 1 };
        return IssuesPage { ok: false, rc: 2, retry_after_sec: w, .. };
    }
    let take = integration_linear_core::min_i64(total - after_cursor, page_size);
    let has_next = after_cursor + take < total;
    return IssuesPage {
        ok:              true,
        rc:              0,
        items:           take,
        has_next_page:   has_next,
        next_cursor:     if has_next { after_cursor + take } else { -1 },
        retry_after_sec: 0,
    };
}
