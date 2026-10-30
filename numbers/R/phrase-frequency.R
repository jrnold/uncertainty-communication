# Phrase a probability and its interval as a frequency ("about 1 in 4").
#
# Pairing rule 1 (pairing.md): a single phrase stands only if the whole
# interval lies strictly between the phrase's neighbours on the same scale;
# otherwise phrase the range on one scale. Rule 3: pass `denom` to put every
# value in a comparison on one base.

# "1 in N" values: every integer from 3 to 10, then round numbers. Neighbours
# of N +- 1 would make "about 1 in 500" demand an interval 0.4% wide.
one_in_grid <- function() {
  steps <- c(1, 1.2, 1.5, 2, 2.5, 3, 4, 5, 6, 7, 8)
  big <- as.vector(outer(steps, 10^(1:6)))
  sort(unique(c(3:10, big)))
}

format_count <- function(x) format(x, big.mark = ",", scientific = FALSE, trim = TRUE)

# The phrase for `est` on one scale, or NA if the interval does not fit it.
phrase_one_in <- function(est, lower, upper, grid) {
  i <- which.min(abs(log(grid) - log(1 / est)))
  if (i == 1L || i == length(grid)) return(NA_character_)
  # Larger N is a smaller probability, so the lower neighbour is 1 / grid[i + 1].
  if (lower > 1 / grid[i + 1] && upper < 1 / grid[i - 1]) {
    paste0("about 1 in ", format_count(grid[i]))
  } else {
    NA_character_
  }
}

phrase_k_in <- function(est, lower, upper, denom) {
  k <- round(est * denom)
  if (k < 1 || k > denom - 1) return(NA_character_)
  if (lower > (k - 1) / denom && upper < (k + 1) / denom) {
    paste0("about ", format_count(k), " in ", format_count(denom))
  } else {
    NA_character_
  }
}

# A range on one base: the smallest power of ten that keeps both endpoints
# whole, distinct and short of the whole population.
phrase_range <- function(lower, upper, denom = NULL) {
  bases <- if (is.null(denom)) 10^(1:7) else denom
  for (d in bases) {
    lo <- round(lower * d)
    hi <- round(upper * d)
    if (lo >= 1 && hi <= d - 1 && lo < hi) {
      return(paste0(
        "between about ", format_count(lo), " in ", format_count(d),
        " and ", format_count(hi), " in ", format_count(d)
      ))
    }
  }
  NA_character_
}

#' Phrase a probability and its interval as a frequency
#'
#' Tries "about 1 in N" (when N is at least 3), then "about k in 10", and gives
#' a range on one base if neither fits the whole interval. With `denom`, only
#' "k in denom" is used, so values in a comparison share a base.
#'
#' @param est,lower,upper Probabilities in (0, 1), with `lower <= est <= upper`.
#'   Recycled to a common length.
#' @param denom Optional common base, for example 100 or 1000.
#' @return A data frame with `est`, `lower`, `upper`, `single` (`TRUE` if one
#'   phrase fits the interval) and `text`. `text` is `NA` if no phrase on the
#'   base works (for example `denom` too small for the interval).
phrase_frequency <- function(est, lower, upper, denom = NULL) {
  stopifnot(
    all(est > 0 & est < 1), all(lower > 0), all(upper < 1),
    all(lower <= est), all(est <= upper),
    is.null(denom) || (length(denom) == 1 && denom >= 2)
  )
  n <- max(length(est), length(lower), length(upper))
  est <- rep_len(est, n)
  lower <- rep_len(lower, n)
  upper <- rep_len(upper, n)
  grid <- one_in_grid()
  text <- character(n)
  single <- logical(n)
  for (i in seq_len(n)) {
    p <- if (is.null(denom)) {
      one <- phrase_one_in(est[i], lower[i], upper[i], grid)
      if (is.na(one)) phrase_k_in(est[i], lower[i], upper[i], 10) else one
    } else {
      phrase_k_in(est[i], lower[i], upper[i], denom)
    }
    single[i] <- !is.na(p)
    text[i] <- if (single[i]) p else phrase_range(lower[i], upper[i], denom)
  }
  data.frame(est = est, lower = lower, upper = upper, single = single, text = text,
    stringsAsFactors = FALSE)
}
