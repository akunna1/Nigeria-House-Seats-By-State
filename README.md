# Nigeria House of Representatives Choropleth Map

A visualization of the distribution of House of Representatives seats across Nigerian states using R.

## Overview

This project creates a choropleth map showing how legislative representation in Nigeria's House of Representatives is distributed across the 36 states and the Federal Capital Territory (FCT).

## Key Facts About Nigerian Legislative Representation

- **House of Representatives**: Each state has a different number of representatives based on population
- **Senate**: Each state has exactly 3 senators, except the FCT which has 4 senators (one per senatorial district)
- **Federal Constituencies**: House of Representatives constituencies are called federal constituencies, with the number per state equal to that state's representation count
- **Population Data**: Representation is based on the 1991 census, which is now significantly outdated
- **Census Frequency**: The last national census was conducted in 2006. Unlike the U.S., Nigeria does not conduct censuses every 10 years
- **Representation Issues**: Some states may be underrepresented or overrepresented due to population changes since 1991

## Data

The dataset includes:
- 36 Nigerian states plus FCT
- House of Representatives seat counts per state
- Senate seat counts per state

### Top 5 States by Representation
- Lagos: 24 seats
- Kano: 24 seats
- Kaduna: 15 seats
- Katsina: 15 seats
- Oyo: 14 seats

### Smallest Representation
- FCT: 2 seats
- Nasarawa: 5 seats
- Bayelsa: 5 seats

## Requirements

Install the following R packages:

```r
install.packages(c("dplyr", "sf", "ggplot2", "rnaturalearth"))

# Install rnaturalearthhires from R-universe
install.packages("rnaturalearthhires", 
                 repos = "https://ropensci.r-universe.dev",
                 type = "source")
```

## Usage

1. Clone this repository
2. Ensure `nigerian_states_legislative_data.csv` is in your working directory
3. Run the R script:

```r
source("nigeria_house_rep_map.R")
```

4. The script will generate `Nigeria_House_of_Representatives_Map.png`

## Files

- `nigeria_house_rep_map.R` - Main R script to generate the map
- `nigerian_states_legislative_data.csv` - Legislative data for all states
- `Nigeria_House_of_Representatives_Map.png` - Generated choropleth map

## Map Features

- **Color Scale**: Blue gradient (light blue = fewer seats, dark blue = more seats)
- **Resolution**: 300 DPI, 12x10 inches
- **Theme**: Minimal design with clear labels and legend

## Notes

The outdated population data (from 1991) means this map reflects historical allocation rather than current population distribution. A new census would likely result in significant reallocation of seats, particularly affecting rapidly growing urban areas like Lagos.

## License

This project is open source and available for educational and research purposes.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Data Source

Legislative representation data compiled from official Nigerian government sources.
