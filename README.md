# Data Visualization in R

**Tools:** R · ggplot2 · dplyr · corrplot · maps

Two visualization projects from my graduate data visualization coursework at Indiana Wesleyan University, rebuilt as clean, reproducible scripts.

1. **Where Americans live:** a population map and data story built with U.S. Census data.
2. **What drives fuel economy:** three correlation matrix designs for the `mtcars` dataset.

---

## 1. Where Americans live

**Data:** U.S. Census Bureau, Vintage 2022 state population estimates, July 1, 2022 ([NST-EST2022-POP](https://www.census.gov/newsroom/press-kits/2022/2022-national-state-population-estimates.html)). The file is in `data/state_population_2022.csv`. The 51 rows add up to the official U.S. total of 333,287,557.

### The data story

I structured this story with the beginning, middle and end framework from Cole Nussbaumer Knaflic's *Storytelling with Data*.

**Beginning: the setting.** The United States has 50 states and 333 million people. It is easy to picture people spread fairly evenly across that map.

**Middle: the tension.** They are not. California (39.0 million) and Texas (30.0 million) together hold **20.7%** of the population, about one in five Americans. The 10 largest states hold **54%**. The 25 smallest of the 51 areas (states plus DC) hold only **15%**. California alone has more people than the 21 smallest states and DC combined.

![Population map](figures/01_state_population_map.png)

**End: why it matters.** Population drives demand. A business choosing where to open stores, hire or advertise would reach one in five Americans by starting in just two states. A national average can also hide what is happening in the few states where most people live.

![Top 10 states](figures/02_top10_states.png)

---

## 2. What drives fuel economy

**Data:** `mtcars`, a dataset built into R. It covers 32 cars and 11 variables, such as miles per gallon (`mpg`), weight (`wt`), cylinders (`cyl`) and horsepower (`hp`).

I built three versions of the same correlation matrix to compare design choices, following the R Graphics Cookbook (section 13.1).

**What the data shows:**
- Heavier cars get worse mileage: weight and mpg correlate at **−0.87**.
- More cylinders mean less mileage: **−0.85**.
- Engine size, weight and cylinders move together: cylinders and displacement correlate at **0.90**.

| Version | Design choices | Best for |
| --- | --- | --- |
| Circles | Circle size and color show strength; red labels at 90° | A quick visual scan |
| Squares | Upper triangle only; black labels at 45° | Removing duplicate cells |
| Coefficients | Exact values, no legend, light palette, clustered order | Reading exact numbers |

![Circles](figures/03_corr_circles.png)
![Squares](figures/04_corr_squares.png)
![Coefficients](figures/05_corr_coefficients.png)

The coefficients version works best for a business audience. It shows exact values, and the clustered order puts related variables next to each other.

---

## How to run it

```r
install.packages(c("ggplot2", "dplyr", "scales", "maps", "mapproj", "corrplot"))
```

```bash
Rscript R/01_population_map.R
Rscript R/02_correlation_matrices.R
```

Charts are saved to `figures/`.

**Note:** the map uses the `maps` package, which covers the lower 48 states and DC. Alaska and Hawaii are included in every calculation but not drawn on the map.

---

**Vence N'tcha** · MBA candidate, Data Analytics Specialization, Indiana Wesleyan University · [More projects](https://github.com/vence6864)
