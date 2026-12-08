# U.S. state population, 2022: choropleth map and top-10 bar chart.
# Data: U.S. Census Bureau, Vintage 2022 estimates (NST-EST2022-POP), July 1, 2022.
#
# Run from the project root:  Rscript R/01_population_map.R

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(maps)
  library(mapproj)
  library(scales)
})

ink   <- "#1F2933"
muted <- "#7B8794"
accent <- "#1D4E89"
author <- "Vence N'tcha"
source_txt <- "Source: U.S. Census Bureau, Vintage 2022 population estimates (July 1, 2022)."

theme_clean <- function() {
  theme_minimal(base_size = 12) +
    theme(
      plot.title          = element_text(face = "bold", color = ink, size = 15),
      plot.subtitle       = element_text(color = muted, margin = margin(b = 8)),
      plot.caption        = element_text(color = muted, size = 9, hjust = 0),
      plot.title.position = "plot",
      plot.caption.position = "plot"
    )
}

pop <- read.csv("data/state_population_2022.csv") %>%
  mutate(region = tolower(state),
         share  = pop_2022 / sum(pop_2022))

# ---- Key numbers for the data story ------------------------------------------
total  <- sum(pop$pop_2022)
ca_tx  <- sum(pop$pop_2022[pop$state %in% c("California", "Texas")])
top10  <- sum(head(sort(pop$pop_2022, decreasing = TRUE), 10))
small25 <- sum(head(sort(pop$pop_2022), 25))
cat(sprintf("U.S. total: %s\n", comma(total)))
cat(sprintf("California + Texas: %s (%.1f%%)\n", comma(ca_tx), 100 * ca_tx / total))
cat(sprintf("Top 10 states: %.1f%% of people\n", 100 * top10 / total))
cat(sprintf("Smallest 25 of 51 areas (states + DC): %.1f%% of people\n", 100 * small25 / total))

# ---- 1. Choropleth map ---------------------------------------------------------
states_map <- map_data("state")            # lower 48 states and DC
map_df <- states_map %>% left_join(pop, by = "region")

labels_df <- pop %>%
  filter(state %in% c("California", "Texas")) %>%
  left_join(
    states_map %>% group_by(region) %>%
      summarise(long = mean(range(long)), lat = mean(range(lat)), .groups = "drop"),
    by = "region"
  ) %>%
  mutate(label = paste0(state, "\n", round(pop_2022 / 1e6, 1), "M"),
         long = ifelse(state == "California", -118.4, long),
         lat  = ifelse(state == "California", 35.0, lat))

p_map <- ggplot(map_df, aes(long, lat, group = group, fill = pop_2022)) +
  geom_polygon(color = "white", linewidth = 0.25) +
  geom_text(data = labels_df, aes(long, lat, label = label), inherit.aes = FALSE,
            color = "white", size = 3.2, fontface = "bold", lineheight = 0.9) +
  coord_map("albers", lat0 = 30, lat1 = 40) +
  scale_fill_gradient(low = "#E8EEF5", high = accent, labels = label_number(scale = 1e-6, suffix = "M"),
                      name = "Population") +
  labs(title = "Two states hold one in five Americans",
       subtitle = "California and Texas together have 69.1 million people, 20.7% of the U.S. population",
       caption = paste0(source_txt, " Alaska and Hawaii not shown.\nChart: ", author)) +
  theme_clean() +
  theme(axis.text = element_blank(), axis.title = element_blank(), panel.grid = element_blank(),
        legend.position = "right")

ggsave("figures/01_state_population_map.png", p_map, width = 10, height = 6, dpi = 200, bg = "white")

# ---- 2. Top 10 states bar chart -------------------------------------------------
top <- pop %>% arrange(desc(pop_2022)) %>% slice_head(n = 10) %>%
  mutate(state = reorder(state, pop_2022),
         highlight = state %in% c("California", "Texas"))

p_bar <- ggplot(top, aes(pop_2022, state, fill = highlight)) +
  geom_col(width = 0.7) +
  geom_text(aes(label = paste0(round(pop_2022 / 1e6, 1), "M")), hjust = -0.15, color = ink, size = 3.6) +
  scale_fill_manual(values = c(`TRUE` = accent, `FALSE` = "#B8C4CE"), guide = "none") +
  scale_x_continuous(labels = label_number(scale = 1e-6, suffix = "M"), expand = expansion(mult = c(0, 0.12))) +
  labs(title = "The 10 largest states hold 54% of all Americans",
       subtitle = "The 10 most populous states, July 1, 2022",
       x = NULL, y = NULL, caption = paste0(source_txt, "\nChart: ", author)) +
  theme_clean() +
  theme(panel.grid.major.y = element_blank(), panel.grid.minor = element_blank())

ggsave("figures/02_top10_states.png", p_bar, width = 9, height = 5, dpi = 200, bg = "white")
cat("Saved figures/01_state_population_map.png and figures/02_top10_states.png\n")
