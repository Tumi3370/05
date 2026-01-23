###求解一元方程，使用uniroot()函数
###x^3-2x-5=0
f <- function(x) 
{
  return(x^3-2*x-5)
}
result<-uniroot(f, c(-10, 10))
cat("方程的解：x =", result$root, "\n")
cat("函数值：f(x) =", result$f.root, "\n")
cat("迭代次数：", result$iter, "\n")
###求解多项式方程，使用 polyroot() 函数
###求解多项式方程：2x^2 + 3x - 5 = 0
coefficients<-c(-5, 3, 2) ###系数按升幂排列：c(-5, 3, 2)
solutions<-polyroot(coefficients)
cat("多项式方程的解：\n")
for(i in 1:length(solutions)) 
{
  cat("x", i, "=", solutions[i], "\n")
}
###求解线性方程组，使用solution函数
###求解方程组：
###2x + 3y = 8
###4x - y = 2
A<-matrix(c(2, 4, 3, -1), nrow = 2, ncol = 2) ###系数矩阵
b<-c(8, 2) ####常数向量
solution<-solve(A, b)
cat("方程组的解：\n")
cat("x =", solution[1], "\n")
cat("y =", solution[2], "\n")
cat("验证：\n")  ###验证解
cat("2x + 3y =", 2*solution[1] + 3*solution[2], "(应为8)\n")
cat("4x - y =", 4*solution[1] - solution[2], "(应为2)\n")
###求解非线性方程组，使用nleqslv包
###安装并加载包
if(!require(nleqslv))
{
  install.packages("nleqslv")
  library(nleqslv)
}
###定义非线性方程组：
###x^2+y^2 = 25
###x-y = 1
equations <- function(vars) {
  x <- vars[1]
  y <- vars[2]
  return(c(
    x^2 + y^2 - 25,  # 第一个方程
    x - y - 1        # 第二个方程
  ))
}
###初始猜测值
initial_guess <- c(1, 1)
###求解
result <- nleqslv(initial_guess, equations)
cat("非线性方程组的解：\n")
cat("x =", result$x[1], "\n")
cat("y =", result$x[2], "\n")
cat("收敛状态：", result$termcd, "\n")
cat("迭代次数：", result$iter, "\n")
###验证解
cat("验证：\n")
cat("x^2 + y^2 =", result$x[1]^2 + result$x[2]^2, "(应为25)\n")
cat("x - y =", result$x[1] - result$x[2], "(应为1)\n")

