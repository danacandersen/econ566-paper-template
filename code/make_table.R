# ---------------------------------------------------------------------------
# Turning results into LaTeX, instead of typing them into the paper by hand.
#
# Typing numbers into paper.tex guarantees that one of them will be stale by
# December. Generate tables from the analysis, \input them, and they update
# whenever the analysis does. paper/paper.tex already has the \input line.
#
# Run this from anywhere in the repository. If it is the first time:
#
#     install.packages(c("here", "modelsummary", "tinytable"))
#
# Then run it, and recompile the paper. The table appears in the Results section.
# ---------------------------------------------------------------------------

library(here)          # resolves paths from the repository root, not the working
                       # directory, so this works from RStudio, Rscript, or the console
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
#
# NOTE what this does NOT do. It uses lm() with default standard errors and no
# fixed effects, because the point here is the table, not the estimator. With
# repeated observations on the same units you will want unit and time fixed
# effects and standard errors clustered at the level treatment is assigned —
# fixest::feols(emissions ~ treated:post | unit + year, cluster = ~unit) is the
# usual starting point. Whether the design identifies anything in YOUR setting is
# the question your empirical strategy section has to answer.
m1 <- lm(emissions ~ treated + post,          data = df)
m2 <- lm(emissions ~ treated * post,          data = df)
m3 <- lm(emissions ~ treated * post + output, data = df)

out <- here("paper", "tables", "results.tex")
dir.create(dirname(out), recursive = TRUE, showWarnings = FALSE)

modelsummary(
  list("(1)" = m1, "(2)" = m2, "(3)" = m3),
  output  = out,
  stars   = c('*' = .1, '**' = .05, '***' = .01),
  gof_map = c("nobs", "r.squared"),
  title   = "Effect of the policy on emissions \\label{tab:results}",
  escape  = FALSE
)

# paper.tex picks this up with
#
#   \IfFileExists{tables/results.tex}{\input{tables/results}}{}
#
# and you refer to it as Table~\ref{tab:results}.
#
# Figures work the same way: save to here("paper", "figures", "name.pdf"), then
# \includegraphics{figures/name.pdf}.
