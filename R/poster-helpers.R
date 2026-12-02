# =============================================================================
#  poster-helpers.R
#  University of Galway colours + a consistent look for plots, tables and
#  flowcharts on the poster. Load it near the top of your .qmd with:
#
#      source("R/poster-helpers.R")
#
#  You can use these helpers as they are; no need to edit this file.
# =============================================================================

library(ggplot2)

# ---- University of Galway colour palette ------------------------------------
galway_colours <- c(
  maroon      = "#a80050",  # Galway Maroon (primary)
  deep_maroon = "#84003d",  # Galway Deep Maroon (primary)
  magenta     = "#e6007e",  # Galway Magenta (primary)
  ocean       = "#0080a3",
  aqua        = "#00b1ba",
  green       = "#00bf6f",
  orange      = "#f58e2f",
  yellow      = "#ffc72b",
  violet      = "#753abd",
  ash         = "#5e514d",
  sandstone   = "#c4c0b7"
)

# Order used when a plot needs several colours (chosen to be easy to tell apart)
galway_palette <- unname(galway_colours[c(
  "maroon", "ocean", "orange", "green", "violet", "aqua", "magenta", "ash"
)])

# ---- ggplot2 ----------------------------------------------------------------
# A clean theme sized for an A1 poster when figures are 10 inches wide.
theme_poster <- function(base_size = 22) {
  theme_minimal(base_size = base_size) +
    theme(
      plot.title.position = "plot",
      plot.title    = element_text(face = "bold", colour = galway_colours[["deep_maroon"]]),
      plot.subtitle = element_text(colour = galway_colours[["ash"]]),
      axis.title    = element_text(colour = "grey25"),
      axis.text     = element_text(colour = "grey30"),
      panel.grid.minor = element_blank(),
      legend.position  = "top",
      legend.justification = "left",
      strip.text = element_text(face = "bold", colour = galway_colours[["deep_maroon"]]),
      plot.margin = margin(10, 15, 10, 10)
    )
}

# Use the Galway palette for discrete colour / fill scales:
#   + scale_colour_galway()   or   + scale_fill_galway()
scale_colour_galway <- function(...) scale_colour_manual(values = galway_palette, ...)
scale_fill_galway   <- function(...) scale_fill_manual(values = galway_palette, ...)
scale_color_galway  <- scale_colour_galway

# ---- gt / gtsummary tables ----------------------------------------------------
# Pipe a gt table OR a gtsummary table into gt_poster() as the last step:
#   my_table |> gt_poster()
# font_size is in points (pt); 20 suits an A1 poster.
gt_poster <- function(x, font_size = 20) {
  if (inherits(x, "gtsummary")) x <- gtsummary::as_gt(x)
  x |>
    gt::opt_table_font(font = c("Inter", "Arial", "Helvetica", "sans-serif")) |>
    gt::tab_options(
      table.font.size = gt::px(font_size / 0.75),  # Quarto/Typst: 1px = 0.75pt
      table.width = gt::pct(100),
      column_labels.background.color = galway_colours[["maroon"]],
      column_labels.font.weight = "bold",
      table.border.top.color = galway_colours[["maroon"]],
      table.border.bottom.color = galway_colours[["maroon"]],
      column_labels.border.bottom.color = galway_colours[["maroon"]],
      row_group.background.color = "#f6e6ee",
      data_row.padding = gt::px(4),
      footnotes.font.size = gt::px(0.8 * font_size / 0.75),
      source_notes.font.size = gt::px(0.8 * font_size / 0.75)
    ) |>
    gt::tab_style(
      style = gt::cell_text(color = "white", weight = "bold"),
      locations = gt::cells_column_labels()
    )
}

# ---- flowchart ---------------------------------------------------------------
# Restyles a {flowchart} object in Galway colours, sized for the poster.
# If boxes look crowded, try a smaller text_size, smaller padding, or a
# taller figure (fig-height in the chunk options).
# Put it just before fc_draw():
#   data |> as_fc(label = "All records") |> fc_filter(...) |>
#     fc_poster() |> fc_draw()
fc_poster <- function(object, text_size = 18, padding = 0.6) {
  object$fc <- object$fc |>
    dplyr::mutate(
      # move exclusion boxes further right so they do not overlap
      x = dplyr::if_else(type == "exclude", x + 0.15, x),
      text_fs = dplyr::if_else(type == "exclude", 0.85 * text_size, text_size),
      text_padding = padding,  # space inside boxes (flowchart default is 1)
      text_color = dplyr::if_else(type == "exclude", galway_colours[["ash"]], "black"),
      bg_fill = dplyr::case_when(
        type == "init"    ~ "#f6e6ee",
        type == "exclude" ~ "#f3f1ee",
        TRUE              ~ "white"
      ),
      border_color = dplyr::if_else(type == "exclude",
                                    galway_colours[["ash"]], galway_colours[["maroon"]])
    )
  object
}
