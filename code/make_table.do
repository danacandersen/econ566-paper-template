* ---------------------------------------------------------------------------
* Turning results into LaTeX, instead of typing them into the paper by hand.
*
* This is the Stata twin of code/make_table.R. Use whichever language you work
* in -- they write the SAME file, paper/tables/results.tex, and paper.tex picks
* it up either way. You do not need to touch paper.tex.
*
* Run this from the repository root, the folder that contains README.md:
*
*     do code/make_table.do
*
* First time only, to install the table command:
*
*     ssc install estout
*
* Then recompile the paper. The table appears in the Results section.
* ---------------------------------------------------------------------------

clear all
set more off

* Stand-in for your real data. Replace this block with `use "data/yours.dta", clear`.
set seed 1
set obs 500
gen treated   = runiform() < 0.4
gen post      = runiform() < 0.5
gen output    = exp(rnormal(3, 0.6))
gen emissions = 100 - 12*treated*post + 0.4*output + rnormal(0, 8)
gen treatedXpost = treated*post

label var treated      "Treated"
label var post         "Post"
label var treatedXpost "Treated $\times$ Post"
label var output       "Output"

* A difference-in-differences specification, as an illustration of the mechanics.
*
* NOTE what this does NOT do. It uses regress with default standard errors and
* no fixed effects, because the point here is the table, not the estimator. With
* repeated observations on the same units you will want unit and time fixed
* effects and standard errors clustered at the level treatment is assigned --
* `reghdfe emissions treatedXpost, absorb(unit year) cluster(unit)` is the usual
* starting point. Whether the design identifies anything in YOUR setting is the
* question your empirical strategy section has to answer.

eststo clear
eststo m1: regress emissions treated post
eststo m2: regress emissions treated post treatedXpost
eststo m3: regress emissions treated post treatedXpost output

capture mkdir "paper/tables"

esttab m1 m2 m3 using "paper/tables/results.tex", replace ///
    booktabs label nomtitles ///
    b(%9.3f) se(%9.3f) ///
    star(* 0.10 ** 0.05 *** 0.01) ///
    stats(N r2, fmt(%9.0fc %9.3f) labels("Observations" "R-squared")) ///
    title("Effect of the policy on emissions\label{tab:results}")

display as result "Wrote paper/tables/results.tex"

* paper.tex picks this up with
*
*   \IfFileExists{tables/results.tex}{\input{tables/results}}{}
*
* and you refer to it as Table~\ref{tab:results}.
*
* Figures work the same way: graph export "paper/figures/name.pdf", replace
* then \includegraphics{figures/name.pdf}.
