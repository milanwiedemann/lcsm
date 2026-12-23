test_that("plot_lcsm handles custom variable names in bivariate LCSM", {
  df <- data_bi_lcsm[, c("id", paste0("x", 1:4), paste0("y", 1:4))]
  names(df) <- c("ID", paste0("depression_", 1:4), paste0("anxiety_", 1:4))

  syn <- specify_bi_lcsm(
    timepoints = 4,
    var_x = "depression_",
    model_x = list(alpha_constant = TRUE, beta = TRUE, phi = TRUE),
    var_y = "anxiety_",
    model_y = list(alpha_constant = TRUE, beta = TRUE, phi = TRUE),
    coupling = list(delta_lag_xy = TRUE, delta_lag_yx = TRUE),
    change_letter_x = "g",
    change_letter_y = "j"
  )

  fit <- suppressWarnings(lavaan::lavaan(
    model = syn,
    data = df,
    meanstructure = TRUE,
    fixed.x = FALSE,
    estimator = "MLR",
    missing = "FIML"
  ))

  expected_layout <- matrix(
    c(
      NA, NA, "anxiety_1", "anxiety_2", "anxiety_3", "anxiety_4",
      NA, NA, "lanxiety_1", "lanxiety_2", "lanxiety_3", "lanxiety_4",
      NA, NA, NA, "danxiety_2", "danxiety_3", "danxiety_4",
      NA, "j2", NA, NA, NA, NA,
      NA, "g2", NA, NA, NA, NA,
      NA, NA, NA, "ddepression_2", "ddepression_3", "ddepression_4",
      NA, NA, "ldepression_1", "ldepression_2", "ldepression_3", "ldepression_4",
      NA, NA, "depression_1", "depression_2", "depression_3", "depression_4"
    ),
    nrow = 8,
    ncol = 6,
    byrow = TRUE
  )

  layout_with_syn <- plot_lcsm(
    lavaan_object = fit,
    lcsm = "bivariate",
    lavaan_syntax = syn,
    return_layout_from_lavaan_syntax = TRUE
  )
  layout_without_syn <- plot_lcsm(
    lavaan_object = fit,
    lcsm = "bivariate",
    return_layout_from_lavaan_syntax = TRUE
  )

  expect_equal(layout_with_syn, expected_layout)
  expect_equal(layout_without_syn, expected_layout)

  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off(), add = TRUE)

  expect_no_warning(expect_no_error(
    plot_lcsm(
      lavaan_object = fit,
      lcsm = "bivariate",
      lavaan_syntax = syn,
      lcsm_colours = TRUE
    )
  ))
  expect_no_warning(expect_no_error(
    plot_lcsm(
      lavaan_object = fit,
      lcsm = "bivariate",
      lcsm_colours = TRUE
    )
  ))
})

test_that("plot_lcsm handles missing or multiple change factors and custom letters", {
  syn <- specify_bi_lcsm(
    timepoints = 5,
    var_x = "x",
    model_x = list(alpha_constant = FALSE, beta = TRUE, phi = FALSE),
    var_y = "y",
    model_y = list(alpha_linear = TRUE, beta = FALSE, phi = FALSE),
    coupling = list(delta_lag_xy = TRUE),
    change_letter_x = "a",
    change_letter_y = "b"
  )

  fit <- suppressWarnings(lavaan::lavaan(
    model = syn,
    data = data_bi_lcsm,
    meanstructure = TRUE,
    fixed.x = FALSE,
    estimator = "MLR",
    missing = "FIML"
  ))

  layout <- plot_lcsm(
    lavaan_object = fit,
    lcsm = "bivariate",
    lavaan_syntax = syn,
    return_layout_from_lavaan_syntax = TRUE
  )

  expect_equal(dim(layout), c(8L, 7L))
  expect_equal(layout[4, 2:3], c("b2", "b3"))
  expect_true(all(is.na(layout[5, ])))

  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off(), add = TRUE)

  expect_no_warning(expect_no_error(
    plot_lcsm(
      lavaan_object = fit,
      lcsm = "bivariate",
      lavaan_syntax = syn,
      lcsm_colours = TRUE
    )
  ))
})

test_that("plot_lcsm handles custom variable names and change letters in univariate LCSM", {
  df <- data_uni_lcsm[, c("id", paste0("x", 1:5))]
  names(df) <- c("id", paste0("score_", 1:5))

  syn <- specify_uni_lcsm(
    timepoints = 5,
    var = "score_",
    model = list(alpha_constant = TRUE, beta = TRUE, phi = TRUE),
    change_letter = "a"
  )

  fit <- suppressWarnings(lavaan::lavaan(
    model = syn,
    data = df,
    meanstructure = TRUE,
    fixed.x = FALSE,
    estimator = "MLR",
    missing = "FIML"
  ))

  layout <- plot_lcsm(
    lavaan_object = fit,
    lcsm = "univariate",
    lavaan_syntax = syn,
    return_layout_from_lavaan_syntax = TRUE
  )

  expect_equal(dim(layout), c(4L, 5L))
  expect_equal(layout[1, 2], "a2")
  expect_equal(layout[4, ], paste0("score_", 1:5))

  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off(), add = TRUE)

  expect_no_warning(expect_no_error(
    plot_lcsm(
      lavaan_object = fit,
      lcsm = "univariate",
      lcsm_colours = TRUE
    )
  ))
})
