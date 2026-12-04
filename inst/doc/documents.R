## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>",
  dpi = 300,
  dev = "png"
)
library(gridmicrotex)
library(grid)

## ----doc----------------------------------------------------------------------
doc <- r"(\documentclass{article}
\usepackage{amsmath, amssymb, amsthm}
\usepackage{physics}
\usepackage{tcolorbox, multicol}
\newtheorem{thm}{Theorem}
\newcommand{\RR}{\mathbb{R}}

\begin{document}
\section{Methods}
We fit a straight line to $n$ observations $(x_i, y_i)$ by least
squares,\footnote{Ordinary least squares: every observation has the
same weight.} which chooses the intercept and slope that minimise the sum
of squared residuals
\[ S(\beta_0, \beta_1) = \sum_{i=1}^{n} (y_i - \beta_0 - \beta_1 x_i)^2. \]
Setting both partial derivatives to zero gives the estimates
\begin{align}
  \pdv{S}{\beta_1} = 0 &\implies \hat\beta_1 = \frac{\sum_i (x_i - \bar x)(y_i - \bar y)}{\sum_i (x_i - \bar x)^2}, \label{slope} \\
  \pdv{S}{\beta_0} = 0 &\implies \hat\beta_0 = \bar y - \hat\beta_1 \bar x. \label{intercept}
\end{align}
The fitted values are $\hat y_i = \hat\beta_0 + \hat\beta_1 x_i$, and
the residuals $e_i = y_i - \hat y_i$ are what is left over. Together
\eqref{slope} and \eqref{intercept} make them sum to zero.

\subsection{Matrix form}
With the design matrix $X$ and the responses $\vb{y} \in \RR^n$, where
\[ X = \mqty(1 & x_1 \\ \vdots & \vdots \\ 1 & x_n), \]
the same estimates are
\begin{equation}
  \hat{\vb*{\beta}} = (X^\top X)^{-1} X^\top \vb{y}
  = \arg\min_{\vb*{\beta}} \norm{\vb{y} - X\vb*{\beta}}^2 .
\end{equation}

\subsection{Assumptions}
The errors are taken to be
\begin{itemize}
  \item independent of one another,
  \item of constant variance $\sigma^2$, and
  \item normally distributed --- which matters only for the tests.
\end{itemize}

\section{Results}
Table~\ref{coef} gives the estimates.
\begin{table}[h]
\centering
\begin{tabular}{lrr}
\toprule
 & Estimate & Std.\ error \\
\midrule
Intercept $\hat\beta_0$ & 1.84 & 0.21 \\
Slope $\hat\beta_1$ & 0.52 & 0.04 \\
\bottomrule
\end{tabular}
\caption{Fitted coefficients.}\label{coef}
\end{table}

\begin{tcolorbox}[title=In practice, colback=yellow!10, colframe=orange!70!black]
Plot the residuals before trusting the standard errors: they are
valid only if the assumptions above hold.
\end{tcolorbox}

\begin{thm}[Gauss--Markov]\label{gm}
With uncorrelated errors of equal variance, least squares has the least
variance among the linear unbiased estimators.
\end{thm}
\begin{proof}
Write any other such estimator as least squares plus a correction, and
show that the correction can only add variance.
\end{proof}
Theorem~\ref{gm} is why \verb|lm(y ~ x)| is the default.

\section{Notation}
\begin{multicols}{2}
\begin{itemize}
  \item $x_i$, the predictor
  \item $y_i$, the response
  \item $\beta_0, \beta_1$, the intercept and slope
  \item $\hat y_i$, the fitted value
  \item $e_i$, the residual
  \item $\sigma^2$, the error variance
\end{itemize}
\end{multicols}
\end{document})"

## ----draw-doc, fig.width = 6, fig.height = 13.4, out.width = "90%"------------
grid.newpage()
grid.latex(doc, input_mode = "document", max_width = 5.6 * 72,
           x = 0.03, y = 0.985, hjust = 0, vjust = 1,
           gp = gpar(fontsize = 11))

## ----justify, fig.width = 6, fig.height = 1.05, out.width = "90%"-------------
para <- r"(Least squares has a closed form, which is why it was the
method of choice long before computers made iterative fitting cheap. It
is also optimal among unbiased linear estimators when the errors are
uncorrelated with equal variance: the Gauss--Markov theorem.)"
grid.newpage()
grid.latex(para, input_mode = "document", max_width = 5.6 * 72,
           justify = TRUE, line_break = "optimal",
           x = 0.03, y = 0.95, hjust = 0, vjust = 1,
           gp = gpar(fontsize = 11))

## ----pdf, eval = FALSE--------------------------------------------------------
# d <- latex_dims(doc, input_mode = "document", max_width = 5.5 * 72,
#                 gp = gpar(fontsize = 11))
# height <- as.numeric(d$height) / 72 + 1   # inches, with margins
# 
# cairo_pdf("methods.pdf", width = 6.5, height = height)
# grid.latex(doc, input_mode = "document", max_width = 5.5 * 72,
#            x = unit(0.5, "in"), y = unit(1, "npc") - unit(0.5, "in"),
#            hjust = 0, vjust = 1, gp = gpar(fontsize = 11))
# dev.off()

## ----sty----------------------------------------------------------------------
sty <- tempfile(fileext = ".sty")
writeLines(c("\\newcommand{\\RR}{\\mathbb{R}}",
             "\\NewDocumentCommand{\\norm}{m}{\\left\\lVert #1\\right\\rVert}"), sty)
load_sty(sty, name = "mymath")

## ----mine, fig.width = 6, fig.height = 0.5, out.width = "70%"-----------------
grid.newpage()
grid.latex(r"(\usepackage{mymath} $f\colon \RR^n \to \RR, \quad \norm{x} \ge 0$)",
           x = 0.5, y = 0.5, gp = gpar(fontsize = 13))

