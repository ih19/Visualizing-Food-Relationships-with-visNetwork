# install.packages("visNetwork")
library(visNetwork)

# --- Chefs ---
chefs <- data.frame(
  id = 1:6,
  label = c("John Doe", "Jane Smith", "Alice Johnson",
            "Robert Brown", "Emily Davis", "Michael Wilson"),
  group = "Chef")

# --- Restaurants ---
restaurants <- data.frame(id = 101:106, 
  label = c("La Trattoria", "Sushi Haven", "Taco Town",
            "Bistro Paris", "Thai Delight", "Indian Spice"),
  group = "Restaurant")

# --- Foods ---
foods <- data.frame(id = 201:212,
  label = c("Pasta", "Lasagna", "Sushi", "Tempura",
            "Tacos", "Burrito", "Coq au Vin", "Crepes",
            "Pad Thai", "Green Curry", "Butter Chicken", "Paneer Tikka"),
  group = "Food")

# --- Chef → Restaurant connections ---
works <- data.frame(
  from = c(1,2,3,4,5,6,1,2,3,4,5,6),
  to   = c(101,102,103,104,105,106,103,101,104,102,106,105))

# --- Restaurant → Food connections ---
serves <- data.frame(
  from = c(101,101,102,102,103,103,104,104,105,105,106,106),
  to   = c(201,202,203,204,205,206,207,208,209,210,211,212))

# --- Combine all nodes and edges ---
nodes <- rbind(chefs, restaurants, foods)
edges <- rbind(works, serves)

# --- Make the network ---
visNetwork(nodes, edges, width = "100%", height = "600px") %>%
  visGroups(groupname = "Chef", color = "lightblue") %>%
  visGroups(groupname = "Restaurant", color = "orange") %>%
  visGroups(groupname = "Food", color = "lightgreen") %>%
  visEdges(arrows = "to") %>%
  visLegend() %>%
  visOptions(highlightNearest = TRUE)

