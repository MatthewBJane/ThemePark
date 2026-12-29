# ThemePark

<div class="hero">
<div class="hero-text">

<p class="hero-title" aria-hidden="true">ThemePark</p>

Fun ggplot2 themes from the movies, shows, games and music you love. Each one has its own colors and font.

<div class="hero-buttons">
<a class="btn btn-primary" href="articles/gallery.html">See the themes</a>
<a class="btn btn-outline-primary" href="articles/ThemePark.html">Get started</a>
</div>

</div>
<div class="hero-plots">
<img src="home/starwars.png" alt="Example plot with the Star Wars theme">
<img src="home/barbie.png" alt="Example plot with the Barbie theme">
<img src="home/nemo.png" alt="Example plot with the Finding Nemo theme">
</div>
</div>

## Add a theme in one line

Install ThemePark from GitHub:

``` r
# install.packages("remotes")
remotes::install_github("MatthewBJane/ThemePark")
```

Then add a theme to any ggplot:

<div class="example">
<div class="example-code">

``` r
library(ggplot2)
library(ThemePark)

ggplot(barbie_box_office, aes(day, daily / 1e6)) +
  geom_point(color = barbie_theme_colors["medium"]) +
  labs(
    title = "Barbie at the box office",
    x = "Days since release",
    y = "Million USD"
  ) +
  theme_barbie()
```

</div>
<div class="example-plot">
<img src="home/example.png" alt="Scatter plot of Barbie's daily box office takings with the Barbie theme">
</div>
</div>

Most fonts are downloaded from Google Fonts the first time you use a theme. The [getting started guide](articles/ThemePark.html) covers fonts, colors, scales and saving plots.

## Pick a ride

<div class="theme-grid">
<a class="theme-card" href="reference/theme_zelda.html"><img src="home/zelda.png" alt="Example plot with the Legend of Zelda theme"><code>theme_zelda()</code></a>
<a class="theme-card" href="reference/theme_alien.html"><img src="home/alien.png" alt="Example plot with the Alien theme"><code>theme_alien()</code></a>
<a class="theme-card" href="reference/theme_wes_anderson.html"><img src="home/grand_budapest.png" alt="Example plot with the Grand Budapest Hotel theme"><code>theme_grand_budapest()</code></a>
<a class="theme-card" href="reference/theme_simpsons.html"><img src="home/simpsons.png" alt="Example plot with the Simpsons theme"><code>theme_simpsons()</code></a>
<a class="theme-card" href="reference/theme_gameofthrones.html"><img src="home/gameofthrones.png" alt="Example plot with the Game of Thrones theme"><code>theme_gameofthrones()</code></a>
<a class="theme-card" href="reference/theme_dune.html"><img src="home/dune.png" alt="Example plot with the Dune theme"><code>theme_dune()</code></a>
</div>

<p class="more"><a href="articles/gallery.html">See the full gallery</a></p>

## Build your own

ThemePark grows through themes that people send in. If your favorite movie, show or game is missing, the [guide to adding a theme](articles/contributing.html) walks you through it.
