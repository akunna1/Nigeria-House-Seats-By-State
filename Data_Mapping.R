# =======================================
# Nigeria House of Representatives Map
# =======================================
# Load libraries
library(dplyr)
library(sf)
library(ggplot2)
library(rnaturalearth)

# --------------------------------
# 1️⃣ Install rnaturalearthhires if needed
# --------------------------------
# This package is needed for state-level boundaries
if (!requireNamespace("rnaturalearthhires", quietly = TRUE)) {
  install.packages("rnaturalearthhires", 
                   repos = "https://ropensci.r-universe.dev",
                   type = "source")
}

library(rnaturalearthhires)

# --------------------------------
# 2️⃣ Read CSV data
# --------------------------------
nigeria_data <- read.csv("nigerian_states_legislative_data.csv", stringsAsFactors = FALSE)

# --------------------------------
# 3️⃣ Get Nigeria shapefile
# --------------------------------
# Get Nigeria administrative boundaries (states)
nigeria_states <- ne_states(country = "nigeria", returnclass = "sf")

# Clean state names for matching
nigeria_states <- nigeria_states %>%
  mutate(State_Clean = gsub(" State", "", name))

# --------------------------------
# 4️⃣ Join legislative data with geographic data
# --------------------------------
# Print state names for debugging
cat("\n=== State names in shapefile ===\n")
print(sort(nigeria_states$State_Clean))
cat("\n=== State names in CSV ===\n")
print(sort(nigeria_data$State))

# Fix common naming mismatches
nigeria_data <- nigeria_data %>%
  mutate(State = case_when(
    State == "Nasarawa" ~ "Nassarawa",
    State == "FCT" ~ "Federal Capital Territory",
    TRUE ~ State
  ))

nigeria_map_data <- nigeria_states %>%
  left_join(nigeria_data, by = c("State_Clean" = "State"))

# Check for unmatched states
cat("\n=== States with missing data ===\n")
print(nigeria_map_data %>% 
        filter(is.na(House_of_Rep_Count)) %>% 
        select(State_Clean))

# --------------------------------
# 5️⃣ Create choropleth map
# --------------------------------
ggplot(data = nigeria_map_data) +
  geom_sf(aes(fill = House_of_Rep_Count), color = "white", linewidth = 0.3) +
  scale_fill_gradient(
    low = "#deebf7",
    high = "#08519c",
    name = "House of Rep\nSeats",
    na.value = "gray90",
    breaks = seq(0, 25, by = 5)
  ) +
  labs(
    title = "Nigeria House of Representatives Seats by State",
    subtitle = "Nigeria’s House representation uses 1991 data; the 2006 census was contested",
    caption = "Source: Nigerian Legislative Data"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(size = 18, face = "bold", hjust = 0.5),
    plot.subtitle = element_text(size = 12, hjust = 0.5),
    plot.caption = element_text(size = 9, hjust = 1),
    legend.position = "right",
    legend.title = element_text(face = "bold", size = 11),
    legend.text = element_text(size = 10),
    panel.background = element_rect(fill = "aliceblue"),
    panel.grid = element_line(color = "gray85", linewidth = 0.2),
    axis.text = element_text(size = 9),
    axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1)
  ) +
  coord_sf()

# --------------------------------
# 6️⃣ Save the map as PNG
# --------------------------------
ggsave("Nigeria_House_of_Representatives_Map.png", width = 12, height = 10, dpi = 300)

# --------------------------------
# 7️⃣ Optional: Print summary statistics
# --------------------------------
cat("\n=== Summary Statistics ===\n")
cat("Total House of Representatives Seats:", sum(nigeria_data$House_of_Rep_Count, na.rm = TRUE), "\n")
cat("States with most seats:\n")
print(nigeria_data %>% 
        arrange(desc(House_of_Rep_Count)) %>% 
        select(State, House_of_Rep_Count) %>% 
        head(5))
cat("\nStates with fewest seats:\n")
print(nigeria_data %>% 
        arrange(House_of_Rep_Count) %>% 
        select(State, House_of_Rep_Count) %>% 
        head(5))