# Chef–Restaurant–Food Network Visualization

This project visualizes the relationships between chefs, restaurants, and foods using the **visNetwork** package in R.  
Each node represents a chef, restaurant, or food item, while edges represent their relationships — such as which chefs work at which restaurants and which foods are served at those restaurants.

---

## Project Overview

The interactive network graph displays three connected layers:

- **Chefs** — Individuals associated with one or more restaurants  
- **Restaurants** — Establishments employing chefs and serving dishes  
- **Foods** — Menu items offered by each restaurant  

The visualization is fully interactive, allowing users to explore relationships by hovering, zooming, and clicking on nodes. 
Each node group is color-coded for clarity, and a legend is included to describe the categories.

---

## Installation

To run this visualization locally, install and load the **visNetwork** package in R:

```r
install.packages("visNetwork")
library(visNetwork)
