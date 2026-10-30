library(testthat)
source("../R/phrase-frequency.R")

test_that("pairing.md rule 1 examples", {
  expect_equal(phrase_frequency(0.26, 0.21, 0.31)$text, "about 1 in 4")
  r <- phrase_frequency(0.26, 0.12, 0.40)
  expect_false(r$single)
  expect_equal(r$text, "between about 1 in 10 and 4 in 10")
})

test_that("an endpoint on a neighbour rejects the phrase", {
  # 1 in 3 is 0.333; reaching it means "about 1 in 3" fits as well as 1 in 4.
  expect_true(is.na(phrase_one_in(0.26, 0.21, 1 / 3, one_in_grid())))
})

test_that("falls back to k in 10 when 1 in N does not fit", {
  expect_equal(phrase_frequency(0.26, 0.21, 0.34)$text, "about 3 in 10")
})

test_that("above 1 in 3 uses k in 10", {
  expect_equal(phrase_frequency(0.70, 0.62, 0.78)$text, "about 7 in 10")
})

test_that("small probabilities use round-number N", {
  expect_equal(phrase_frequency(0.002, 0.0018, 0.0023)$text, "about 1 in 500")
  expect_equal(
    phrase_frequency(0.002, 0.001, 0.004)$text,
    "between about 1 in 1,000 and 4 in 1,000"
  )
})

test_that("denom puts a comparison on one base (rule 3)", {
  r <- phrase_frequency(c(0.12, 0.18), c(0.115, 0.175), c(0.125, 0.185), denom = 100)
  expect_equal(r$text, c("about 12 in 100", "about 18 in 100"))
  expect_equal(
    phrase_frequency(0.12, 0.08, 0.16, denom = 100)$text,
    "between about 8 in 100 and 16 in 100"
  )
})

test_that("returns NA when denom is too coarse for the interval", {
  expect_true(is.na(phrase_frequency(0.02, 0.01, 0.03, denom = 10)$text))
})

test_that("rejects values outside (0, 1) and unordered intervals", {
  expect_error(phrase_frequency(1.2, 0.1, 0.3))
  expect_error(phrase_frequency(0.2, 0.3, 0.4))
})
