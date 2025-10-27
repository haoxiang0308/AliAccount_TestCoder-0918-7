# Генерация случайного имени файла для сохранения диаграммы
random_name <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Загрузка данных и создание диаграммы рассеяния
data(mtcars)
png(random_name)  # Открываем устройство вывода PNG
plot(mtcars$wt, mtcars$mpg, 
     main = "Диаграмма рассеяния: Вес vs. Пробег", 
     xlab = "Вес (1000 lbs)", 
     ylab = "Пробег (mpg)",
     pch = 19, 
     col = "steelblue")
abline(lm(mpg ~ wt, data = mtcars), col = "red")  # Добавляем линию регрессии
dev.off()  # Закрываем устройство вывода

cat("Диаграмма рассеяния сохранена в файл:", random_name, "\n")