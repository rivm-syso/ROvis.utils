test_that("ro_color only accepts existing color_name", {
  expect_identical(
    ro_color("donkergeel"),
    "#ffb612"
  )
})

test_that("configured tints take precedence over calculated tints", {
  cols <- c(paars = "#42145f", paars_tint90 = "#000000")

  expect_identical(ro_color("paars_tint90", base_colors = cols), "#000000")

  expect_identical(
    ro_color("paars_tint50", base_colors = cols),
    tint_color("#42145f", 0.5)
  )
})
