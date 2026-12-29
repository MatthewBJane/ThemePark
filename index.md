# ThemePark: popular culture ggplot themes

![theme_park_banner](https://github.com/MatthewBJane/ThemePark/assets/52077481/91916a23-e466-4dcb-b5c2-cb2c4fe55f04)

theme_park_banner

# Welcome to the Theme Park

Theme Park is a package for fun ggplot themes related to popular culture
(movies, TV shows, video-games, etc.). I don’t have much time to expand
this further so please consider submitting a theme!

## Submit a Theme

Please help grow this package by submitting your own custom ggplot theme
for a movie, show, or videogame. To submit, edit the
[`theme_template.R`](http://matthewbjane.com/ThemePark/inst/theme_template.R)
script file or run `ThemePark:::new_theme_park_theme()` and send the
edited script to <matthew.jane@uconn.edu> or submit a pull request. I
will review it and add it or respond with suggested edits. Have fun with
it!

## Themes contributed

| Name | Theme | Creator(s) |
|----|----|----|
| **Barbie** | [`theme_barbie()`](http://matthewbjane.com/ThemePark/reference/theme_barbie.md) | Matthew B. Jané |
| **Oppenheimer** | [`theme_oppenheimer()`](http://matthewbjane.com/ThemePark/reference/theme_oppenheimer.md) | Matthew B. Jané & Toki Liam |
| **Star Wars** | [`theme_starwars()`](http://matthewbjane.com/ThemePark/reference/theme_starwars.md) | Matthew B. Jané |
| **Zelda** | [`theme_zelda()`](http://matthewbjane.com/ThemePark/reference/theme_zelda.md) | Alex Slavenko |
| **Terminator** | [`theme_terminator()`](http://matthewbjane.com/ThemePark/reference/theme_terminator.md) | Alex Slavenko |
| **Spiderman** | [`theme_spiderman()`](http://matthewbjane.com/ThemePark/reference/theme_spiderman.md) | Velu P.K. Immonen |
| **Avatar** | [`theme_avatar()`](http://matthewbjane.com/ThemePark/reference/theme_avatar.md) | Velu P.K. Immonen |
| **Gryffindor** | [`theme_gryffindor()`](http://matthewbjane.com/ThemePark/reference/theme_hogwarts.md) | Begum Ozemek |
| **Hufflepuff** | [`theme_hufflepuff()`](http://matthewbjane.com/ThemePark/reference/theme_hogwarts.md) | Begum Ozemek |
| **Ravenclaw** | [`theme_ravenclaw()`](http://matthewbjane.com/ThemePark/reference/theme_hogwarts.md) | Begum Ozemek |
| **Slytherin** | [`theme_slytherin()`](http://matthewbjane.com/ThemePark/reference/theme_hogwarts.md) | Begum Ozemek |
| **Futurama** | [`theme_futurama()`](http://matthewbjane.com/ThemePark/reference/theme_futurama.md) | Tylor J. Harlow |
| **Simpsons** | [`theme_simpsons()`](http://matthewbjane.com/ThemePark/reference/theme_simpsons.md) | Tylor J. Harlow |
| **Lord of the Rings** | [`theme_lordoftherings()`](http://matthewbjane.com/ThemePark/reference/theme_lordoftherings.md) | Ethan Milne |
| **Game of Thrones** | [`theme_gameofthrones()`](http://matthewbjane.com/ThemePark/reference/theme_gameofthrones.md) | Brennan Antone |
| **Godfather** | [`theme_godfather()`](http://matthewbjane.com/ThemePark/reference/theme_godfather.md) | Francisco Garre-Frutos |
| **Finding Nemo** | [`theme_nemo()`](http://matthewbjane.com/ThemePark/reference/theme_nemo.md) | Christopher T. Kenny |
| **Friends** | [`theme_friends()`](http://matthewbjane.com/ThemePark/reference/theme_friends.md) | Alexis van STRAATEN |
| **Alien** | [`theme_alien()`](http://matthewbjane.com/ThemePark/reference/theme_alien.md) | Luke Pilling |
| **Grand Budapest Hotel** | [`theme_grand_budapest()`](http://matthewbjane.com/ThemePark/reference/theme_wes_anderson.md) | Katya Kustova |
| **Asteroid City** | [`theme_asteroid_city()`](http://matthewbjane.com/ThemePark/reference/theme_wes_anderson.md) | Katya Kustova |
| **French Dispatch** | [`theme_french_dispatch()`](http://matthewbjane.com/ThemePark/reference/theme_wes_anderson.md) | Katya Kustova |
| **Moonrise Kingdom** | [`theme_moonrise_kingdom()`](http://matthewbjane.com/ThemePark/reference/theme_wes_anderson.md) | Katya Kustova |
| **Elf** | [`theme_elf()`](http://matthewbjane.com/ThemePark/reference/theme_elf.md) | Christopher T. Kenny |

## Installation

You can install the development version of `ThemePark` from
[GitHub](https://github.com/) with:

``` r

# install.packages("remotes")
remotes::install_github("MatthewBJane/ThemePark")
```

## Example

There are many theme options, listed above. You can see the list within
your R session using:

``` r

library(ThemePark)
head(themepark_themes)
#>         theme                     creator
#> 1      barbie             Matthew B. Jané
#> 2 oppenheimer Matthew B. Jané & Toki Liam
#> 3    starwars             Matthew B. Jané
#> 4       zelda               Alex Slavenko
#> 5  terminator               Alex Slavenko
#> 6   spiderman           Velu P.K. Immonen
```

The Barbie theme
([`theme_barbie()`](http://matthewbjane.com/ThemePark/reference/theme_barbie.md))
has been one of the most popular themes from `ThemePark`. Use it with
the included dataset `barbie_box_office` like below:

``` r

library(ggplot2)

# see suggested colours in the palette
barbie_theme_colors
#>        text       panel      border     lighter       light      medium 
#> "#a62675ff" "#fdf6faff" "#d74ea2ff" "#f5d1e6ff" "#eeb4d7ff" "#d74ea2ff" 
#>        dark 
#> "#bf2986ff"

# plot Box Office Takings (in million USD) over Days Since Release
ggplot(barbie_box_office |> dplyr::mutate(daily=daily/1000000), 
       aes(x = day, y = daily)) +
    geom_smooth(method = 'loess', 
                color  = barbie_theme_colors["dark"],
                fill   = barbie_theme_colors["light"]) +
    geom_point(color = barbie_theme_colors["medium"]) +
    labs(title = "Barbie Scatter Plot",
         subtitle = "Daily box office takings",
         caption  = "Source: www.boxofficemojo.com",
         x = "Days since release",
         y = "Box office takings (million USD)") +
    theme_barbie()
#> `geom_smooth()` using formula = 'y ~ x'
```

![](reference/figures/README-unnamed-chunk-3-1.png)

Below is an example of using the Game of Thrones theme.

``` r

# see suggested colours in the palette
gameofthrones_theme_colors
#> background       text      panel     border    lighter      light     medium 
#>  "#1f0700"  "#D7B257"  "#F2F3B8"  "#BD6D33"  "#F2F3B8"  "#DFCB69"  "#BD6D33" 
#>       dark 
#>  "#8C4522"

`X variable` <- rnorm(50, 0, 1)
`Y variable` <- rnorm(50, 0, 1)

ggplot(data = NULL, aes(x = `X variable`, y = `Y variable`)) +
  theme_gameofthrones(gameofthrones_font = TRUE) +
  geom_smooth(method = "lm",
              color = gameofthrones_theme_colors["dark"],
              fill = gameofthrones_theme_colors["light"]) +
  geom_point(color = gameofthrones_theme_colors["medium"]) +
  ggtitle("Game of Thrones Scatter Plot")
#> `geom_smooth()` using formula = 'y ~ x'
```

![](reference/figures/README-example-1.png)

We can mix this with colors from the Barbie theme.

``` r

g <- ggplot(mpg, aes(cty))
g + geom_density(fill = barbie_theme_colors["medium"]) +
    labs(
        title = "Density plot",
        subtitle = "City Mileage",
        caption = "Source: mpg",
        x = "City Mileage"
    ) +
    theme_gameofthrones()
```

![](reference/figures/README-cars-1.png)

``` r

ggplot(data = NULL, aes(x = `X variable`, y = `Y variable`)) +
  theme_avatar(avatar_font = TRUE) +
  geom_smooth(method = "lm", color = avatar_theme_colors["dark"], fill = avatar_theme_colors["light"]) +
  geom_point(color = avatar_theme_colors["medium"]) +
  ggtitle("Avatar Scatter Plot")
#> `geom_smooth()` using formula = 'y ~ x'
```

![](reference/figures/README-unnamed-chunk-4-1.png)

``` r

ggplot(data.frame(x = rnorm(100), y = rnorm(100)), aes(x, y)) +
  geom_smooth(method = "lm", color = godfather_theme_colors["dark"], fill = godfather_theme_colors["light"]) +
  geom_point(color = godfather_theme_colors["medium"]) +
  labs(title = "The Godfather theme", x = "Variable x", y = "Variable y") +
  theme_godfather(godfather_font = TRUE)
#> `geom_smooth()` using formula = 'y ~ x'
```

![](reference/figures/README-unnamed-chunk-5-1.png)

## Citation

### BibTeX:

``` R
@software{JaneBarbie2023,
  author = {Jané, Matthew B. and Pilling, Luke C. and Kenny, Christopher T.},
  month = {6},
  title = {ThemePark: popular culture ggplot themes},
  url = {https://github.com/MatthewBJane/ThemePark},
  version = {0.0.1},
  year = {2023}
}
```

### APA:

Jané, M.B., Pilling, Luke C., & Kenny, Christopher T. (2023). ThemePark:
popular culture ggplot themes (Version 0.0.9) \[Source Code\].
<https://github.com/MatthewBJane/ThemePark>
