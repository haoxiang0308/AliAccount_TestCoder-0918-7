# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data = NULL, output_dir = ".", ...) {
  # Carregar a biblioteca ggplot2 se não estiver carregada
  if (!require(ggplot2)) {
    stop("O pacote ggplot2 é necessário para esta função.")
  }
  
  # Gerar dados aleatórios se nenhum dado for fornecido
  if (is.null(data)) {
    data <- rnorm(1000, mean = 50, sd = 15)  # 1000 valores normais com média 50 e desvio padrão 15
  }
  
  # Converter dados em um dataframe se necessário
  if (!is.data.frame(data)) {
    data <- data.frame(values = data)
    names(data) <- "values"
  }
  
  # Criar o histograma com ggplot2
  p <- ggplot(data, aes(x = values)) +
    geom_histogram(bins = 30, fill = "lightblue", color = "black", alpha = 0.7) +
    labs(title = "Histograma",
         x = "Valores",
         y = "Frequência") +
    theme_minimal()
  
  # Gerar um nome de arquivo aleatório
  random_name <- paste0("histogram_", sample(10000:99999, 1), ".png")
  file_path <- file.path(output_dir, random_name)
  
  # Salvar o histograma
  ggsave(file_path, plot = p, width = 8, height = 6, dpi = 300)
  
  cat("Histograma salvo como:", file_path, "\n")
  return(file_path)
}

# Exemplo de uso:
# generate_histogram()
# generate_histogram(rnorm(500, mean=30, sd=10))