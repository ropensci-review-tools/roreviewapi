#' Check template variables in GitHub issue
#'
#' @param orgrepo GitHub organization and repo as single string separated by
#' forward slash (`org/repo`).
#' @param issue_num Number of issue from which to extract opening comment
#' @return Comment as character string
#' @family ropensci
#' @export
check_issue_template <- function (orgrepo, issue_num) {

    x <- get_issue_body (orgrepo, issue_num)

    yaml_space_check <- yaml_space (x)
    if (!yaml_space (x)) {
        out <- "Error: Submission template must have space before closing '---' in YAML header"
        attr (out, "proceed_with_checks") <- FALSE
        return (out)
    }

    html_optional <- c ("statsgrade", "statsversion")
    html_must_have <- setdiff (html_variables, html_optional)

    submission_type <- get_html_variable (x, "submission-type")
    if (length (submission_type) == 0L) {
        out <- c ("Error: Submission template is missing HTML variables.")
        attr (out, "proceed_with_checks") <- FALSE
        return (out)
    }
    if (submission_type %in% c ("Pre-submission", "pre-envio")) {
        not_in_presub <- c ("editor", "reviewers-list", "due-dates-list")
        html_must_have <- html_must_have [!html_must_have %in% not_in_presub]
    }

    chk <- vapply (
        html_must_have,
        function (i) check_html_variable (x, i),
        character (1)
    )

    # separate checks for optional stats variables:
    for (v in html_optional) {
        if (has_html_variable (x, v)) {
            chk <- c (chk, check_html_variable (x, v))
        }
    }

    chk <- chk [which (nzchar (chk))]

    out <- ""
    if (length (chk) > 0L) {

        msg <- paste0 (
            "The following problem",
            ifelse (length (chk) == 1, " was ", "s were "),
            "found in your submission template:\n\n"
        )
        out <- paste0 (
            msg,
            paste0 ("- ", unname (chk), collapse = "\n")
        )
    }

    proceed_with_checks <- TRUE

    if (grepl ("URL.*is not valid", out)) {

        out <- paste0 (
            out,
            "\n",
            "The package could not be checked because of ",
            "problems with the URL.\nEditors: Please ensure ",
            "these problems are rectified, and then call ",
            "`@ropensci-review-bot check package`."
        )

        proceed_with_checks <- FALSE

    } else if (nchar (out) > 0L) {

        out <- paste0 (
            out,
            "\n",
            "Editors: Please ensure these problems with the ",
            "submission template are rectified. Package checks ",
            "have been started regardless."
        )
    }

    attr (out, "proceed_with_checks") <- proceed_with_checks

    return (out)
}

get_issue_body <- function (orgrepo, issue_num) {

    get_issue_body_and_date (orgrepo, issue_num)$body
}

#' Get opening comment and creation date of an issue
#'
#' @return List with 'body' (character vector of lines) and 'created_at'
#' (character timestamp, or `NULL`).
#' @noRd
get_issue_body_and_date <- function (orgrepo, issue_num) {

    org <- strsplit (orgrepo, "/|%2F") [[1]] [1]
    repo <- strsplit (orgrepo, "/|%2F") [[1]] [2]

    qry <- issue_body_qry (
        org = org,
        repo = repo,
        issue_num = issue_num
    )

    x <- gh::gh_gql (qry)
    body <- x$data$repository$issue$body
    if (is.null (body)) body <- ""
    list (
        body = strsplit (body, "\\n") [[1]],
        created_at = x$data$repository$issue$createdAt
    )
}

#' The YAML front-matter in issue template MUST have a blank line before the
#' final `---` for the HTML variables in the template to be parsed properly.
#'
#' @param body The direct body of the opening issue template, as a character
#' vector.
#' @return `FALSE` if there is no space between the final YAML header line and
#' the closing `---`; otherwise `TRUE`
#' @noRd
yaml_space <- function (body) {

    # Remove any terminal (windows) carriage returns:
    body <- gsub ("\\r$", "", body)

    yaml_patterns <- grep ("^\\-\\-\\-$", body)
    if (length (yaml_patterns) == 0L) {
        return (FALSE)
    }

    yaml_close <- min (yaml_patterns)
    head <- body [seq_len (yaml_close)]

    empty <- which (!nzchar (head))
    if (length (empty) == 0L) {
        return (FALSE)
    }

    # And there should be an "empty" just before 'yaml_close':
    min (yaml_close - empty) == 1L
}

html_variables <- c (
    "author1",
    "repourl",
    "submission-type",
    "statsgrade",
    "statsversion",
    "editor",
    "reviewers-list",
    "due-dates-list"
)

# Note "Estandar" has to be converted to non-accented "a"
# to avoid warnings about non-ASCII characters in code
submission_types <-
    c ("Standard", "Estandar", "Stats", "Pre-submission", "pre-envio")

stats_grades <- c ("bronze", "silver", "gold")

#' Check whether one HTML variable exists in issue template
#'
#' @param x The opening comment of issue as a character string
#' @param variable The HTML variable to be checked
#' @return Logical flag indicating whether or not the variable is okay.
#' @noRd
has_html_variable <- function (x, variable) {

    variable <- match.arg (variable, html_variables)

    var_open <- paste0 ("<\\!\\-\\-", variable, "\\-\\->")
    var_close <- gsub (variable, paste0 ("end-", variable), var_open)

    open_pos <- grep (var_open, x)
    close_pos <- grep (var_close, x)

    chk <- length (open_pos) == 1L &&
        length (close_pos) == 1L &&
        (identical (open_pos, close_pos) ||
            max (diff (c (open_pos, close_pos)) == 1))

    return (chk)
}

#' Extract value of one HTML variable from issue template
#'
#' This presumes `has_html_variable` has already been called to confirm the
#' variable exists.
#'
#' @param x The opening comment of issue as a character string
#' @param variable The HTML variable to be checked
#' @return Logical flag indicating whether or not the variable is okay.
#' @noRd
get_html_variable <- function (x, variable) {

    variable <- match.arg (variable, html_variables)

    var_open <- paste0 ("<\\!\\-\\-", variable, "\\-\\->")
    var_close <- gsub (variable, paste0 ("end-", variable), var_open)

    open_pos <- grep (var_open, x)

    ptn <- paste0 (
        "^.*", var_open, "|",
        var_close, ".*$"
    )

    return (gsub (ptn, "", x [open_pos]))
}

#' Check one HTML variable in issue template
#'
#' @param x The opening comment of issue as a character string
#' @param variable The HTML variable to be checked
#' @return Logical flag indicating whether or not the variable is okay.
#' @noRd
check_html_variable <- function (x, variable) {

    variable <- match.arg (variable, html_variables)

    if (!has_html_variable (x, variable)) {
        return (paste0 (
            "HTML variable [", variable,
            "] is missing"
        ))
    }

    x <- get_html_variable (x, variable)

    out <- ""

    if (variable == "author1") {

        # GitHub handle only (#17):
        check <- grepl ("^@(\\w|\\-|\\_)+$", x)
        if (!check) {
            out <- paste0 (
                "'author1' variable must be ",
                "GitHub handle only ('@myhandle')"
            )
        }

    } else if (variable == "repourl") {

        if (!url_exists (x)) {
            out <- paste0 ("URL = [", x, "] is not valid")
        }

    } else if (variable == "submission-type") {

        # Have to iconv to convert accented "a" to ascii:
        x <- iconv (x, to = "ASCII//TRANSLIT")
        if (!x %in% submission_types) {
            out <- paste0 (
                "submission type must be one of [",
                paste0 (submission_types, collapse = ", "),
                "]"
            )
        }

    } else if (variable == "statsgrade") {

        if (!tolower (x) %in% stats_grades) {
            out <- paste0 (
                "'statsgrade' variable must be one of [",
                paste0 (stats_grades, collapse = ", "),
                "]"
            )
        }

    } else if (variable == "statsversion") {

        if (!x %in% stats_versions$version) {
            out <- paste0 (
                "'statsversion' variable must be one of [",
                paste0 (stats_versions$version, collapse = ", "),
                "]"
            )
        }
    }

    return (out)
}

#' Determine whether a GitHub issue is a Stats submission
#'
#' @param orgrepo GitHub organization and repo as single string separated by
#' forward slash (`org/repo`).
#' @param issue_num Number of issue from which to extract submission type.
#' @return `TRUE` if the submission type is "Stats", otherwise `FALSE`.
#' @family ropensci
#' @export
issue_is_stats <- function (orgrepo, issue_num) {

    body <- get_issue_body (orgrepo, issue_num)
    type <- get_html_variable (body, "submission-type")
    length (type) > 0L && type == "Stats"
}


#' identify whether an issue already has a 'pkgmatch' suggestions.
#'
#' @param orgrepo GitHub 'org/repo', generally 'ropensci/software-review'.
#' @param issue_num Number of issue to search.
#' @return 'NULL' is issue has no 'pkgmatch' suggestions, otherwise the date of
#' the latest 'pkgmatch' comment.
#' @noRd
issue_has_pkgmatch <- function (orgrepo, issue_num) {

    org <- strsplit (orgrepo, "/|%2F") [[1]] [1]
    repo <- strsplit (orgrepo, "/|%2F") [[1]] [2]

    qry <- issue_cmt_qry (
        org = org,
        repo = repo,
        issue_num = issue_num
    )

    x <- gh::gh_gql (qry)
    cmts <- x$data$repository$issue$comments$nodes
    if (length (cmts) == 0L) {
        return (FALSE)
    }
    is_bot <- vapply (
        cmts,
        function (i) identical (i$author$login, "ropensci-review-bot"),
        logical (1L)
    )
    cmts_bot <- cmts [is_bot]
    cmts_bot_body <- strsplit (vapply (
        cmts_bot,
        function (i) if (is.null (i$body)) "" else i$body,
        character (1L)
    ), "\\n")
    cmts_bot_created <- vapply (
        cmts_bot,
        function (i) i$createdAt,
        character (1L)
    )
    ptn <- "^\\s*\\#\\#\\sFive\\smost\\ssimilar"
    pkgmatch_cmt <- vapply (cmts_bot_body, function (b) {
        any (grepl (ptn, b))
    }, logical (1L))
    ret <- NULL
    if (any (pkgmatch_cmt)) {
        cmt_index <- which (pkgmatch_cmt)
        ret <- max (cmts_bot_created [cmt_index])
    }

    return (ret)
}

issue_body_qry <- function (org, repo, issue_num) {

    paste0 ("{
        repository(owner:\"", org, "\", name:\"", repo, "\") {
            issue(number:", issue_num, ") {
                  body
                  createdAt
            }
        }
    }")
}

issue_cmt_qry <- function (org, repo, issue_num) {

    paste0 ("{
        repository(owner:\"", org, "\", name:\"", repo, "\") {
            issue(number:", issue_num, ") {
                comments (first: 30) {
                    nodes {
                        author {
                            login
                        }
                        body
                        createdAt
                    }
                }
            }
        }
    }")
}

#' Check whether issue template has sub-directory
#'
#' This is only called from within 'collate_editor_check()' and not directly
#' from plumber, so doesn't need to be exported. It is also only called from
#' within 'collate_editor_check()', via the 'add_subdir_info()' function. That
#' is then only triggered for packages already identified as lying within a
#' sub-directory, so the duplicated 'get_issue_body()' is okay here, as hardly
#' ever triggered.
#'
#' @param orgrepo GitHub organization and repo as single string separated by
#' forward slash (`org/repo`).
#' @param issue_num Number of issue from which to extract opening comment
#' @return 'TRUE' is the issue template specified "Sub-directory:", otherwise
#' 'FALSE'.
#' @family ropensci
#' @noRd
issue_template_has_subdir <- function (orgrepo, issue_num) {

    x <- get_issue_body (orgrepo, issue_num)
    yaml_start <- grep ("^\\-+>$", x)
    if (length (yaml_start) > 1L) {
        yaml_start <- min (yaml_start)
    }
    if (length (yaml_start) > 0L) {
        x <- x [-seq_len (yaml_start)]
    }
    yaml_end <- grep ("^\\-+$", x)
    if (length (yaml_end) == 0L) {
        return (TRUE)
    }
    yaml_end <- min (yaml_end)
    x_yaml <- x [seq_len (yaml_end)]
    any (grepl ("^Sub\\-directory\\:", x_yaml))
}
