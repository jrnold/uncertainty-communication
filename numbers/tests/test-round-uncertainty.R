library(testthat)
source("../R/round-uncertainty.R")

test_that("PDG examples from the 2024 Review introduction", {
  expect_equal(round_uncertainty(0.827, 0.119)$text, "0.83 ± 0.12")
  expect_equal(round_uncertainty(0.827, 0.367)$text, "0.8 ± 0.4")
})

test_that("PDG boundaries: 354 stays two digits, 355 drops to one, 950 rounds up to 1.0", {
  expect_equal(uncertainty_decimals(0.354), 2L)
  expect_equal(uncertainty_decimals(0.355), 1L)
  expect_equal(uncertainty_decimals(0.949), 1L)
  # 0.950 to 0.999 round up to 1.0 and keep two digits, so one decimal place.
  expect_equal(uncertainty_decimals(0.950), 1L)
  expect_equal(round_uncertainty(1.2345, 0.967)$text, "1.2 ± 1.0")
})

test_that("GLP 9 example: 1.3578 mg with U = 0.5775 mg gives 1.36 +- 0.58", {
  expect_equal(round_uncertainty(1.3578, 0.5775, "gum2")$text, "1.36 ± 0.58")
})

test_that("JCGM 101 5.5.2 asymmetric interval, one digit of u", {
  r <- round_interval(0.983, 1.088, 0.028, "gum1")
  expect_equal(r$text, "[0.98, 1.09]")
})

test_that("outward rounding widens, nearest does not", {
  r <- round_interval(0.9831, 1.0881, 0.028, "gum1", "outward")
  expect_equal(r$text, "[0.98, 1.09]")
  r2 <- round_interval(0.9871, 1.0811, 0.028, "gum1", "outward")
  expect_equal(r2$text, "[0.98, 1.09]")
})

test_that("large uncertainties round to tens", {
  expect_equal(round_uncertainty(12345, 280, "gum1")$text, "12300 ± 300")
})

test_that("vectorised over est and u", {
  r <- round_uncertainty(c(0.827, 12.2135), c(0.119, 0.03215), "gum1")
  expect_equal(r$text, c("0.8 ± 0.1", "12.21 ± 0.03"))
})

test_that("round_ratio keeps an upper limit of 0.996 below the null (Efird 2021)", {
  r <- round_ratio(0.90, 0.81, 0.996)
  expect_true(r$upper < 1)
  expect_gt(r$extra, 0)
  expect_equal(r$text, "0.900 [0.810, 0.996]")
})

test_that("round_ratio keeps a lower limit of 1.004 above the null", {
  r <- round_ratio(1.30, 1.004, 1.68)
  expect_true(r$lower > 1)
})

test_that("round_ratio adds nothing when PDG digits already preserve the call", {
  r <- round_ratio(1.52, 1.21, 1.91)
  expect_equal(r$extra, 0L)
  expect_equal(r$text, "1.52 [1.21, 1.91]")
})

test_that("round_ratio keeps an interval that spans the null spanning it", {
  r <- round_ratio(1.02, 0.996, 1.05)
  expect_true(r$lower <= 1 && r$upper >= 1)
})

test_that("round_ratio is vectorised", {
  r <- round_ratio(c(0.90, 1.52), c(0.81, 1.21), c(0.996, 1.91))
  expect_equal(nrow(r), 2L)
})

test_that("round_asymmetric averages errors within 10% of their average", {
  r <- round_asymmetric(1.234, 0.119, 0.125)
  expect_true(r$symmetric)
  expect_equal(r$text, "1.23 ± 0.12")
})

test_that("round_asymmetric lets the narrower error set the digits for both", {
  r <- round_asymmetric(0.827, 0.367, 0.119)
  expect_false(r$symmetric)
  expect_equal(r$text, "0.83 +0.12 / -0.37")
  expect_equal(r$decimals, 2L)
  # Narrower error is 0.367 here, which PDG rounds to one digit.
  r2 <- round_asymmetric(0.827, 0.367, 0.9)
  expect_equal(r2$text, "0.8 +0.9 / -0.4")
})

test_that("round_asymmetric: a difference of exactly 10% of the average is not symmetric", {
  expect_false(round_asymmetric(1, 0.19, 0.21)$symmetric)
  expect_true(round_asymmetric(1, 0.20, 0.21)$symmetric)
})

test_that("round_asymmetric is vectorised and follows the rule argument", {
  r <- round_asymmetric(c(0.827, 1.234), c(0.367, 0.119), c(0.119, 0.125), "gum1")
  expect_equal(nrow(r), 2L)
  expect_equal(r$text, c("0.8 +0.1 / -0.4", "1.2 ± 0.1"))
})
