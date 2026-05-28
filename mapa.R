library(leaflet)
library(magrittr)

leaflet() %>%
  addTiles() %>%
  addMarkers(lng = -73.933, lat = 4.483, popup = "Laguna de Ubaque")
library(leaflet)
library(magrittr)

# Lista de sitios con coordenadas
sitios <- data.frame(
  nombre = c("Serranía de Los Yariguíes", "Río Claro", "Laguna de Ubaque",
             "Serranía de La Lindosa", "Cañón del Río Güejar", "Laguna de Sonso",
             "Serranía de San Lucas", "Laguna de Tota", "Serranía de Macuira",
             "Río Anchicayá"),
  lat = c(6.439, 5.897, 4.483, 2.620, 3.370, 3.900, 7.670, 5.550, 11.650, 3.550),
  lng = c(-73.367, -74.873, -73.933, -72.645, -73.750, -76.300, -74.000, -72.933, -72.250, -76.883)
)

# Crear mapa con todos los sitios
leaflet(sitios) %>%
  addTiles() %>%
  addMarkers(~lng, ~lat, popup = ~nombre)
library(leaflet)
library(magrittr)

# Datos de sitios con coordenadas, descripciones y fotos
sitios <- data.frame(
  nombre = c("Serranía de Los Yariguíes", "Río Claro", "Laguna de Ubaque",
             "Serranía de La Lindosa", "Cañón del Río Güejar", "Laguna de Sonso",
             "Serranía de San Lucas", "Laguna de Tota", "Serranía de Macuira",
             "Río Anchicayá"),
  lat = c(6.439, 5.897, 4.483, 2.620, 3.370, 3.900, 7.670, 5.550, 11.650, 3.550),
  lng = c(-73.367, -74.873, -73.933, -72.645, -73.750, -76.300, -74.000, -72.933, -72.250, -76.883),
  descripcion = c(
    "Montañas y bosques en Santander, hábitat de aves únicas.",
    "Reserva natural con río cristalino y cavernas en Antioquia.",
    "Laguna sagrada en Cundinamarca, rodeada de montañas.",
    "Formaciones rocosas y arte rupestre en Guaviare.",
    "Paisajes selváticos y cascadas en el Meta.",
    "Santuario de aves en el Valle del Cauca.",
    "Bosques tropicales y biodiversidad en Bolívar.",
    "La laguna más grande de Colombia, en Boyacá.",
    "Desierto con oasis y montañas en La Guajira.",
    "Río selvático con gran biodiversidad en el Pacífico."
  ),
  foto = c(
    "https://upload.wikimedia.org/wikipedia/commons/4/4a/Yariguies.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/3/3a/Rio_Claro.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/1/1a/Laguna_de_Ubaque.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/9/9d/Serrania_La_Lindosa.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/2/2a/Ca%C3%B1on_del_Rio_Guejar.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/5/5a/Laguna_de_Sonso.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/6/6a/Serrania_de_San_Lucas.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/7/7a/Laguna_de_Tota.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/8/8a/Serrania_de_Macuira.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/9/9a/Rio_Anchicaya.jpg"
  ),
  stringsAsFactors = FALSE
)

# Crear mapa con popups enriquecidos
leaflet(sitios) %>%
  addTiles() %>%
  addMarkers(
    ~lng, ~lat,
    popup = ~paste0("<b>", nombre, "</b><br>", descripcion,
                    "<br><img src='", foto, "' width='200'>")
  )
saveWidget(mapa, "mapa_colombia.html", selfcontained = TRUE)
install.packages("htmlwidgets")   # solo la primera vez
library(htmlwidgets)              # cargar la librería
saveWidget(mapa, "mapa_colombia.html", selfcontained = TRUE)
install.packages("htmlwidgets")   # solo la primera vez
library(htmlwidgets)              # cargar la librería
saveWidget(mapa, "mapa_colombia.html", selfcontained = TRUE)
library(leaflet)
library(magrittr)
library(htmlwidgets)

# Crear el mapa y guardarlo en la variable 'mapa'
mapa <- leaflet() %>%
  addTiles() %>%
  addMarkers(lng = -73.933, lat = 4.483, popup = "Laguna de Ubaque")


