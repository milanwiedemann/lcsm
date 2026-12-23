#' Plot simplified path diagram of univariate and bivariate latent change score models
#' 
#' @description Note that the following three arguments are needed to create a plot (see below for more details):
#' - `lavaan_object`: the lavaan fit object needs to be specified together with a
#' - `lcsm`: a string indicating whether the latent change score model is "univariate" or "bivariate", and
#' - `lavaan_syntax`: a separate object with the lavaan syntax as a string
#'
#' @param lavaan_object lavaan object of a univariate or bivariate latent change score model.
#' @param lavaan_syntax String, lavaan syntax of the lavaan object specified in \code{lavaan_object}.
#' If \code{lavaan_syntax} is provided a layout matrix will be generated automatically.
#' @param layout Matrix, specifying number and location of manifest and latent variables of LCS model specified in  \code{lavaan_object}.
#' @param return_layout_from_lavaan_syntax Logical, if TRUE and \code{lavaan_syntax} is provided, the layout matrix generated for \link[semPlot]{semPaths} will be returned for inspection of further customisation.
#' @param lcsm String, specifying whether lavaan_object represent a "univariate" or "bivariate" LCS model.
#' @param what See \code{semPlot}. "path" to show unweighted grey edges, "par" to show parameter estimates as weighted (green/red) edges
#' @param whatLabels See \link[semPlot]{semPaths}. "label" to show edge names as label, "est" for parameter estimates, "hide" to hide edge labels.
#' @param lcsm_colours Logical, if TRUE the following colours will be used to highlight different parts of the model: Observed variables (White); Latent true scores (Green); Latent change scores (Blue) ; Change factors (Yellow).
#' @param edge.width See \link[semPlot]{semPaths}.
#' @param node.width  See \link[semPlot]{semPaths}.
#' @param border.width See \link[semPlot]{semPaths}.
#' @param fixedStyle See \link[semPlot]{semPaths}.
#' @param freeStyle See \link[semPlot]{semPaths}.
#' @param residuals See \link[semPlot]{semPaths}.
#' @param label.scale See \link[semPlot]{semPaths}.
#' @param sizeMan See \link[semPlot]{semPaths}.
#' @param sizeLat See \link[semPlot]{semPaths}.
#' @param intercepts See \link[semPlot]{semPaths}.
#' @param fade See \link[semPlot]{semPaths}.
#' @param nCharNodes See \link[semPlot]{semPaths}.
#' @param curve_covar See \link[semPlot]{semPaths}.
#' @param edge.label.cex See \link[semPlot]{semPaths}.
#' @param nCharEdges See \link[semPlot]{semPaths}.
#' @param ... Other arguments passed on to \link[semPlot]{semPaths}.
#' @importFrom lavaan lavInspect
#' @references Sacha Epskamp (2019). semPlot: Path Diagrams and Visual Analysis of Various SEM Packages' Output. R package version 1.1.1.
#' \url{https://CRAN.R-project.org/package=semPlot/}
#' @examples
#' # Simplified plot of univariate lcsm
#' lavaan_syntax_uni <- fit_uni_lcsm(
#'   data = data_bi_lcsm,
#'   var = c("x1", "x2", "x3", "x4", "x5"),
#'   model = list(
#'     alpha_constant = TRUE,
#'     beta = TRUE,
#'     phi = TRUE
#'   ),
#'   return_lavaan_syntax = TRUE,
#'   return_lavaan_syntax_string = TRUE
#' )
#'
#' lavaan_object_uni <- fit_uni_lcsm(
#'   data = data_bi_lcsm,
#'   var = c("x1", "x2", "x3", "x4", "x5"),
#'   model = list(
#'     alpha_constant = TRUE,
#'     beta = TRUE,
#'     phi = TRUE
#'   )
#' )
#'
#' plot_lcsm(
#'   lavaan_object = lavaan_object_uni,
#'   what = "cons", whatLabels = "invisible",
#'   lavaan_syntax = lavaan_syntax_uni,
#'   lcsm = "univariate"
#' )
#' \dontrun{
#' # Simplified plot of bivariate lcsm
#' lavaan_syntax_bi <- fit_bi_lcsm(
#'   data = data_bi_lcsm,
#'   var_x = c("x1", "x2", "x3", "x4", "x5"),
#'   var_y = c("y1", "y2", "y3", "y4", "y5"),
#'   model_x = list(
#'     alpha_constant = TRUE,
#'     beta = TRUE,
#'     phi = TRUE
#'   ),
#'   model_y = list(
#'     alpha_constant = TRUE,
#'     beta = TRUE,
#'     phi = TRUE
#'   ),
#'   coupling = list(
#'     delta_lag_xy = TRUE,
#'     delta_lag_yx = TRUE
#'   ),
#'   return_lavaan_syntax = TRUE,
#'   return_lavaan_syntax_string = TRUE
#' )
#'
#' lavaan_object_bi <- fit_bi_lcsm(
#'   data = data_bi_lcsm,
#'   var_x = c("x1", "x2", "x3", "x4", "x5"),
#'   var_y = c("y1", "y2", "y3", "y4", "y5"),
#'   model_x = list(
#'     alpha_constant = TRUE,
#'     beta = TRUE,
#'     phi = TRUE
#'   ),
#'   model_y = list(
#'     alpha_constant = TRUE,
#'     beta = TRUE,
#'     phi = TRUE
#'   ),
#'   coupling = list(
#'     delta_lag_xy = TRUE,
#'     delta_lag_yx = TRUE
#'   )
#' )
#'
#' plot_lcsm(
#'   lavaan_object = lavaan_object_bi,
#'   what = "cons", whatLabels = "invisible",
#'   lavaan_syntax = lavaan_syntax_bi,
#'   lcsm = "bivariate"
#' )
#' }
#'
#' @return Plot
#' @export
#'

plot_lcsm <- function(lavaan_object,
                      layout = NULL,
                      lavaan_syntax = NULL,
                      return_layout_from_lavaan_syntax = FALSE,
                      lcsm = c("univariate", "bivariate"),
                      lcsm_colours = FALSE,
                      curve_covar = .5,
                      what = "path",
                      whatLabels = "est",
                      edge.width = 1,
                      node.width = 1,
                      border.width = 1,
                      fixedStyle = 1,
                      freeStyle = 1,
                      residuals = FALSE,
                      label.scale = FALSE,
                      sizeMan = 3,
                      sizeLat = 5,
                      intercepts = FALSE,
                      fade = FALSE,
                      nCharNodes = 0,
                      nCharEdges = 0,
                      edge.label.cex = 0.5,
                      # DoNotPlot = TRUE,
                      ...) {
  lcsm <- match.arg(lcsm)

  lavaan_pt <- NULL
  if (is.null(layout) || isTRUE(lcsm_colours)) {
    if (is.null(lavaan_syntax)) {
      if (missing(lavaan_object) || is.null(lavaan_object)) {
        stop("Either 'lavaan_object' or 'lavaan_syntax' must be provided.")
      }
      lavaan_pt <- as.data.frame(lavaan::parTable(lavaan_object), stringsAsFactors = FALSE)
    } else {
      lavaan_pt <- as.data.frame(lavaan::lavaanify(lavaan_syntax), stringsAsFactors = FALSE)
    }
    nodes <- extract_lcsm_nodes(lavaan_pt = lavaan_pt, lcsm = lcsm)
  }

  if (is.null(layout)) {
    if (lcsm == "univariate") {
      timepoints_x <- length(nodes$x$mani)
      change_factors_x_num <- length(nodes$x$cf)

      row_x_mani_vars_layout <- nodes$x$mani
      row_x_latent_vars_layout <- nodes$x$lts
      row_x_change_scores_layout <- c(
        NA,
        nodes$x$lcs,
        rep(NA, max(0L, timepoints_x - 1L - length(nodes$x$lcs)))
      )
      row_x_change_factors_layout <- c(
        NA,
        nodes$x$cf,
        rep(NA, max(0L, timepoints_x - 1L - change_factors_x_num))
      )

      layout_from_lavaan_syntax <- base::matrix(
        c(
          row_x_change_factors_layout,
          row_x_change_scores_layout,
          row_x_latent_vars_layout,
          row_x_mani_vars_layout
        ),
        ncol = timepoints_x,
        nrow = 4,
        byrow = TRUE
      )
    } else {
      max_timepoints <- max(length(nodes$x$mani), length(nodes$y$mani))
      rows_x <- build_bivariate_rows(nodes$x, max_timepoints)
      rows_y <- build_bivariate_rows(nodes$y, max_timepoints)

      layout_from_lavaan_syntax <- base::matrix(
        c(
          rows_y$mani,
          rows_y$lts,
          rows_y$lcs,
          rows_y$cf,
          rows_x$cf,
          rows_x$lcs,
          rows_x$lts,
          rows_x$mani
        ),
        ncol = max_timepoints + 2L,
        nrow = 8,
        byrow = TRUE
      )
    }

    if (isTRUE(return_layout_from_lavaan_syntax)) {
      return(layout_from_lavaan_syntax)
    }
    layout_to_plot <- layout_from_lavaan_syntax
  } else {
    layout_to_plot <- layout
  }

  if (isTRUE(lcsm_colours)) {
    lcsm_colour_matrix <- build_lcsm_colours(
      lavaan_object = lavaan_object,
      nodes = nodes,
      intercepts = intercepts
    )
  } else {
    lcsm_colour_matrix <- "white"
  }

  graph <- semPlot::semPaths(
    object = lavaan_object,
    layout = layout_to_plot,
    what = what,
    color = lcsm_colour_matrix,
    whatLabels = whatLabels,
    edge.width = edge.width,
    node.width = node.width,
    border.width = border.width,
    fixedStyle = fixedStyle,
    freeStyle = freeStyle,
    residuals = residuals,
    label.scale = label.scale,
    sizeMan = sizeMan,
    sizeLat = sizeLat,
    intercepts = intercepts,
    fade = fade,
    nCharNodes = 0,
    nCharEdges = 0,
    edge.label.cex = edge.label.cex,
    DoNotPlot = TRUE,
    ...
  )

  # aww where did I get this from, must have googled it
  graph$graphAttributes$Edges$curve <- ifelse(graph$Edgelist$bidir, curve_covar, 0)

  # Create plot
  plot(graph)
}

# Extract observed, latent true score, latent change score, and change factor
# node names from a lavaan parameter table without assuming variable prefixes.
extract_lcsm_nodes <- function(lavaan_pt, lcsm) {
  meas <- lavaan_pt[lavaan_pt$op == "=~", c("lhs", "rhs"), drop = FALSE]
  meas <- meas[!duplicated(meas), , drop = FALSE]

  lts_edges <- meas[!(meas$rhs %in% meas$lhs), , drop = FALSE]
  all_lts <- unique(lts_edges$lhs)
  if (length(all_lts) == 0L) {
    stop("Could not identify latent true score variables from model syntax.")
  }

  lcs_edges <- meas[meas$rhs %in% all_lts, , drop = FALSE]
  all_lcs <- unique(lcs_edges$lhs)
  cf_edges <- meas[meas$rhs %in% all_lcs, , drop = FALSE]

  if (lcsm == "univariate") {
    x_lts <- all_lts
    y_lts <- character(0)
  } else {
    autoreg <- lavaan_pt[
      lavaan_pt$op == "~" &
        lavaan_pt$lhs %in% all_lts &
        lavaan_pt$rhs %in% all_lts,
      c("lhs", "rhs"),
      drop = FALSE
    ]

    x_set <- all_lts[1L]
    repeat {
      neighbors <- c(
        autoreg$lhs[autoreg$rhs %in% x_set],
        autoreg$rhs[autoreg$lhs %in% x_set]
      )
      next_set <- union(x_set, neighbors)
      if (length(next_set) == length(x_set)) {
        break
      }
      x_set <- next_set
    }

    x_lts <- all_lts[all_lts %in% x_set]
    y_lts <- all_lts[!(all_lts %in% x_set)]
    if (length(y_lts) == 0L) {
      stop("Could not identify two constructs for bivariate LCSM.")
    }
  }

  collect_construct <- function(lts) {
    mani <- lts_edges$rhs[match(lts, lts_edges$lhs)]
    lcs <- unique(lcs_edges$lhs[lcs_edges$rhs %in% lts])
    cf <- unique(cf_edges$lhs[cf_edges$rhs %in% lcs])
    list(mani = mani, lts = lts, lcs = lcs, cf = cf)
  }

  list(
    x = collect_construct(x_lts),
    y = if (lcsm == "bivariate") collect_construct(y_lts) else NULL
  )
}

# Map LCSM node roles to colours aligned with semPlot::semPaths node ordering.
build_lcsm_colours <- function(lavaan_object, nodes, intercepts) {
  role_colours <- character(0)
  for (construct in list(nodes$x, nodes$y)) {
    if (is.null(construct)) {
      next
    }
    role_colours[construct$mani] <- "white"
    role_colours[construct$lts] <- "#56C667FF"
    role_colours[construct$lcs] <- "#2D718EFF"
    role_colours[construct$cf] <- "#FDE725FF"
  }

  vars <- semPlot::semPlotModel(lavaan_object)@Vars
  colours <- unname(role_colours[vars$name])
  colours[is.na(colours)] <- "white"

  if (isTRUE(intercepts)) {
    return(list(
      man = colours[vars$manifest],
      lat = colours[!vars$manifest]
    ))
  }
  colours
}

# Build the four padded layout rows for one construct in a bivariate LCSM.
build_bivariate_rows <- function(construct, max_timepoints) {
  tp <- length(construct$mani)
  list(
    mani = c(NA, NA, construct$mani, rep(NA, max_timepoints - tp)),
    lts = c(NA, NA, construct$lts, rep(NA, max_timepoints - tp)),
    lcs = c(NA, NA, NA, construct$lcs, rep(NA, max(0L, max_timepoints - 1L - length(construct$lcs)))),
    cf = c(NA, construct$cf, rep(NA, max(0L, max_timepoints + 1L - length(construct$cf))))
  )
}
