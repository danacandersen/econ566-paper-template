# ---------------------------------------------------------------------------
# Turning results into LaTeX, instead of typing them into the paper by hand.
#
# Typing numbers into paper.tex guarantees that one of them will be stale by
# December. Generate tables from the analysis, \input them, and they update
# whenever the analysis does.
#
# install.packages(c("modelsummary", "tinytable"))
# ---------------------------------------------------------------------------

library(modelsummary)

# Stand-in for your real data. Replace with the actual thing.
set.seed(1)
n  <- 500
df <- data.frame(
  treated   = rbinom(n, 1, 0.4),
  post      = rbinom(n, 1, 0.5),
  output    = rlnorm(n, 3, 0.6)
)
df$emissions <- 100 - 12 * df$treated * df$post + 0.4 * df$output + rnorm(n, 0, 8)

# A difference-in-differences specification, as an illustration of the mechanics.
# Whether this design identifies anything in YOUR setting is the question your
# empirical strategy section has to answer.
m1 <- lm(emissions ~ treated + post,                data = df)
m2 <- lm(emissions ~ treated * post,                data = df)
m3 <- lm(emissions ~ treated * post + output,       data = df)

modelsummary(
  list("(1)" = m1, "(2)" = m2, "(3)" = m3),
  output    = "../paper/tables/results.tex",
  booktabs  = TRUE,
  stars     = c('*' = .1, '**' = .05, '***' = .01),
  gof_map   = c("nobs", "r.squared"),
  title     = "Effect of the policy on emissions \\label{tab:results}",
  escape    = FALSE
)

# Then, in paper.tex:
#
#   \input{tables/results}
#
# and refer to it as Table~\ref{tab:results}.
#
# Figures work the same way: save to ../paper/figures/name.pdf, then
# \includegraphics{figures/name.pdf}.
