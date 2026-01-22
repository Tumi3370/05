#实验二
#1.计算数据均值函数
my_mean <- function(x) {
  sum(x) / length(x)
}
#2.计算标准差函数
my_std <- function(x) {
  n <- length(x)
  mean_x <- my_mean(x)
  sqrt(sum((x - mean_x)^2) / (n - 1))
}
#3.计算中位数函数
my_median <- function(x) {
  x_sorted <- sort(x)
  n <- length(x_sorted)
  if (n %% 2 == 1) {
    return(x_sorted[(n + 1) / 2])
  } else {
    return((x_sorted[n / 2] + x_sorted[n / 2 + 1]) / 2)
  }
}
