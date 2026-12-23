stats_type <- "Submission type: <!--submission-type-->Stats<!--end-submission-type-->"
grade_line <- "Badge grade: <!--statsgrade-->gold<!--end-statsgrade-->"
version_line <- function (v) {
    paste0 ("Standards version: <!--statsversion-->", v, "<!--end-statsversion-->")
}

test_that ("stats_version_at", {
    date_before_first_version <- "2021-10-07"
    expect_null (stats_version_at (date_before_first_version))
    expect_null (stats_version_at (NA))
    expect_null (stats_version_at (NULL))
    expect_equal (stats_version_at ("2021-10-08"), "0.1")
    expect_equal (stats_version_at ("2022-11-24"), "0.1")
    expect_equal (stats_version_at ("2022-11-25"), "0.2")
    expect_equal (stats_version_at ("2025-03-01"), "0.2")
    expect_equal (stats_version_at ("2026-10-19"), "0.2")
    expect_equal (stats_version_at ("2026-10-20"), "0.3")
    expect_equal (stats_version_at ("2030-01-01"), "0.3")
    # GitHub timestamps:
    expect_equal (stats_version_at ("2025-03-01T10:11:12Z"), "0.2")
})

test_that ("stats_versions table is up to date", {
    skip_on_cran ()
    skip_if_offline ()
    expect_equal (
        utils::tail (stats_versions$version, 1L),
        stats_version (truncated = TRUE)
    )
})

test_that ("add_stats_version", {
    body <- c ("Intro", stats_type, grade_line, "Other")
    new <- add_stats_version (body, "2025-01-01")
    expect_equal (new, c ("Intro", stats_type, grade_line, version_line ("0.2"), "Other"))

    # Windows line endings kept (as from 'get_issue_body()'):
    body_crlf <- paste0 (c ("Intro", stats_type, grade_line, "Other"), "\r")
    new <- add_stats_version (body_crlf, "2025-01-01")
    expect_equal (new [4], paste0 (version_line ("0.2"), "\r"))
    expect_length (new, 5L)

    # No grade line -> after submission type:
    body <- c ("Intro", stats_type, "Other")
    new <- add_stats_version (body, "2026-11-01")
    expect_equal (new, c ("Intro", stats_type, version_line ("0.3"), "Other"))

    # Existing value untouched:
    body <- c (stats_type, grade_line, version_line ("0.1"))
    expect_identical (add_stats_version (body, "2026-11-01"), body)

    # Not stats:
    body <- c ("Submission type: <!--submission-type-->Standard<!--end-submission-type-->", "x")
    expect_identical (add_stats_version (body, "2026-11-01"), body)

    # Date before first version:
    body <- c (stats_type, grade_line)
    expect_identical (add_stats_version (body, "2020-01-01"), body)
})

test_that ("statsversion template check", {
    expect_equal (check_html_variable (version_line ("0.2"), "statsversion"), "")
    expect_match (
        check_html_variable (version_line ("9.9"), "statsversion"),
        "must be one of"
    )
    expect_true (has_html_variable (version_line ("0.2"), "statsversion"))
    expect_false (has_html_variable (stats_type, "statsversion"))
})
