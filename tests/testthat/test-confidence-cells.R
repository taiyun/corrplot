test_that('A missing interval does not shift the estimates in plotCI', {
  x = data.frame(A = c(1, 3, 2, NA, NA, NA), B = 1:6, C = c(3, 1, 2, 6, 4, 5))
  M = cor(x, use = 'pairwise.complete.obs')
  ci = cor.mtest(x)

  # Only B and C have enough complete pairs for an interval.
  draw = corrplot
  environment(draw) = new.env(parent = environment(corrplot))
  heights = list()
  environment(draw)$segments = function(x0, y0, ...) {
    heights[[length(heights) + 1]] <<- y0
  }
  draw(M, type = 'upper', diag = FALSE, plotCI = 'rect', cl.pos = 'n',
       lowCI.mat = ci$lowCI, uppCI.mat = ci$uppCI)
  expect_equal(heights[[1]], 2 + M['B', 'C'] / 2)
})

test_that('No symbols are needed without a complete interval', {
  M = cor(iris[, 1:3])
  missing = M * NA_real_
  for (style in c('circle', 'square', 'rect')) {
    expect_silent(corrplot(M, plotCI = style, lowCI.mat = missing,
                           uppCI.mat = missing))
  }
})
