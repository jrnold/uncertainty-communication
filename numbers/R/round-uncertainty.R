# Round an estimate and its uncertainty together.
#
# The uncertainty sets the digits: keep one or two significant digits of the
# uncertainty, then round the estimate to the same decimal place. Rules follow
# docs/notes/digits-for-uncertainty.md (GUM 7.2.6, NIST GLP 9, PDG 2024).

#' Decimal places implied by an uncertainty
#'
#' @param u Positive uncertainties (standard errors, half-widths).
#' @param rule `"pdg"` keeps two significant digits when the three leading digits
#'   are 100 to 354, one for 355 to 949, and rounds 950 to 999 up to the next
#'   power of ten with two digits. `"gum2"` always keeps two, `"gum1"` one.
#' @return Integer decimal places; negative means round to tens, hundreds, etc.
uncertainty_decimals <- function(u, rule = c("pdg", "gum2", "gum1")) {
  rule <- match.arg(rule)
  stopifnot(is.numeric(u), all(is.na(u) | u > 0))
  k <- floor(log10(u))
  sig <- switch(
    rule,
    gum2 = rep(2L, length(u)),
    gum1 = rep(1L, length(u)),
    pdg = {
      lead <- floor(u / 10^(k - 2) + 1e-9)
      ifelse(lead <= 354, 2L, ifelse(lead <= 949, 1L, 2L))
    }
  )
  if (rule == "pdg") {
    # 950 to 999 rounds up to 1000, so the unit moves up one place.
    carry <- floor(u / 10^(k - 2) + 1e-9) >= 950
    k <- ifelse(carry, k + 1, k)
  }
  as.integer(sig - 1L - k)
}

#' Round an estimate to the digits its uncertainty supports
#'
#' @param est Estimates.
#' @param u Uncertainties, same length as `est` (or length 1).
#' @inheritParams uncertainty_decimals
#' @return A data frame with `est`, `u`, `decimals`, and `text` ("0.83 ± 0.12").
round_uncertainty <- function(est, u, rule = c("pdg", "gum2", "gum1")) {
  rule <- match.arg(rule)
  d <- uncertainty_decimals(u, rule)
  est_r <- round(est, d)
  u_r <- round(u, d)
  data.frame(
    est = est_r,
    u = u_r,
    decimals = d,
    text = paste0(format_places(est_r, d), " ± ", format_places(u_r, d)),
    stringsAsFactors = FALSE
  )
}

#' Round interval endpoints to the decimal place of the uncertainty
#'
#' Nearest rounding, as in JCGM 101:2008 5.5.2. Use `direction = "outward"` to
#' round the lower limit down and the upper limit up (conservative; see the
#' notes for the little evidence behind it).
#'
#' @param lower,upper Interval endpoints.
#' @param u The uncertainty whose digits set the places (for example the
#'   narrower half-width).
#' @inheritParams uncertainty_decimals
#' @param direction `"nearest"` or `"outward"`.
round_interval <- function(
  lower,
  upper,
  u,
  rule = c("pdg", "gum2", "gum1"),
  direction = c("nearest", "outward")
) {
  direction <- match.arg(direction)
  d <- uncertainty_decimals(u, match.arg(rule))
  scale <- 10^d
  if (direction == "nearest") {
    lo <- round(lower, d)
    hi <- round(upper, d)
  } else {
    lo <- floor(lower * scale + 1e-9) / scale
    hi <- ceiling(upper * scale - 1e-9) / scale
  }
  data.frame(
    lower = lo,
    upper = hi,
    decimals = d,
    text = paste0("[", format_places(lo, d), ", ", format_places(hi, d), "]"),
    stringsAsFactors = FALSE
  )
}

format_places <- function(x, d) {
  vapply(
    seq_along(x),
    function(i) formatC(x[i], format = "f", digits = max(d[i], 0L)),
    character(1)
  )
}

#' Round a ratio and its interval so the significance call survives
#'
#' Goldilocks rounding (Efird 2021) for odds, risk and hazard ratios. The
#' decimals start from the PDG digits of the delta-method standard error on the
#' ratio scale (`est * log-scale SE`), then increase until the rounded interval
#' falls on the same side of `null` as the unrounded one. Digits are decimal
#' places, which counts from unity for values below 1.
#'
#' @param est,lower,upper Ratio estimate and interval limits (all positive).
#' @param null The null value, 1 for ratios.
#' @param max_decimals Upper bound on the search.
#' @return A data frame with the rounded `est`, `lower`, `upper`, `decimals`,
#'   `extra` (places added beyond the PDG floor) and `text`.
round_ratio <- function(est, lower, upper, null = 1, max_decimals = 6L) {
  stopifnot(all(est > 0), all(lower > 0), all(upper > lower), all(lower <= est), all(est <= upper))
  n <- max(length(est), length(lower), length(upper))
  est <- rep_len(est, n)
  lower <- rep_len(lower, n)
  upper <- rep_len(upper, n)
  side <- function(lo, hi) ifelse(lo > null, 1L, ifelse(hi < null, -1L, 0L))
  floor_d <- pmax(uncertainty_decimals(est * (log(upper) - log(lower)) / (2 * 1.96), "pdg"), 0L)
  d <- integer(n)
  for (i in seq_len(n)) {
    target <- side(lower[i], upper[i])
    di <- floor_d[i]
    while (di < max_decimals &&
      side(round(lower[i], di), round(upper[i], di)) != target) {
      di <- di + 1L
    }
    d[i] <- di
  }
  e <- round(est, d)
  lo <- round(lower, d)
  hi <- round(upper, d)
  data.frame(
    est = e,
    lower = lo,
    upper = hi,
    decimals = d,
    extra = d - floor_d,
    text = paste0(
      format_places(e, d), " [", format_places(lo, d), ", ", format_places(hi, d), "]"
    ),
    stringsAsFactors = FALSE
  )
}

#' Round an estimate with asymmetric errors (PDG rule)
#'
#' If the two errors differ by less than 10% of their average, the average is
#' used as a symmetric error and rounded by `rule`. Otherwise the narrower error
#' sets the decimal place for both. Estimates and errors are rounded to that
#' place.
#'
#' @param est Estimates.
#' @param minus,plus Positive lower and upper errors (distances from `est`).
#' @inheritParams uncertainty_decimals
#' @return A data frame with `est`, `minus`, `plus`, `decimals`, `symmetric`
#'   (whether the errors were averaged) and `text`.
round_asymmetric <- function(est, minus, plus, rule = c("pdg", "gum2", "gum1")) {
  rule <- match.arg(rule)
  stopifnot(is.numeric(minus), is.numeric(plus), all(minus > 0), all(plus > 0))
  n <- max(length(est), length(minus), length(plus))
  est <- rep_len(est, n)
  minus <- rep_len(minus, n)
  plus <- rep_len(plus, n)
  avg <- (minus + plus) / 2
  symmetric <- abs(plus - minus) < 0.1 * avg - 1e-12
  u <- ifelse(symmetric, avg, pmin(minus, plus))
  d <- uncertainty_decimals(u, rule)
  e <- round(est, d)
  lo <- round(ifelse(symmetric, avg, minus), d)
  hi <- round(ifelse(symmetric, avg, plus), d)
  data.frame(
    est = e,
    minus = lo,
    plus = hi,
    decimals = d,
    symmetric = symmetric,
    text = ifelse(
      symmetric,
      paste0(format_places(e, d), " ± ", format_places(lo, d)),
      paste0(format_places(e, d), " +", format_places(hi, d), " / -", format_places(lo, d))
    ),
    stringsAsFactors = FALSE
  )
}
