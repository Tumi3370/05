###function的使用
######function: 在R中，我们使用function来创建自定义函数。函数可以接收输入参数，并返回一个结果
######基本语法 
######function_name <- function(参数1, 参数2, ...) {
####################################################函数体
####################################################return(结果)
###################################################}
###案例一：
#######计算圆的面积
calculate_area<-function(radius) 
{
  area <-pi*radius^2
  return(area)
}
######使用函数
result<-calculate_area(5)
print(result) 
###案例二
#######多参数函数
calculate_bmi<-function(weight, height) 
  {
  bmi<-weight/(height^2)
  return(bmi)
  }
bmi_result <- calculate_bmi(70, 1.75)
print(bmi_result)
#########################################################################################################################################################
###if和else的使用
######用于条件判断。if后面跟一个条件表达式，如果为TRUE，则执行相应的代码块；否则，可以执行else后面的代码块。
######基本语法
############if (条件) {条件为TRUE时执行的代码}
############else {条件为FALSE时执行的代码}
###案例一
######核对属性
check_number<-function(x) 
{
  if (x>0) {
    return("正数")
  } else if (x<0) {
    return("负数")
  } else {
    return("零")
  }
}
print(check_number(5))  
print(check_number(-3))  
print(check_number(0))
###案例二
######多个条件的判断
grade_evaluation<-function(score) 
  {
  if (score>= 90) {
    return("优秀")
  } else if (score >= 80) {
    return("良好")
  } else if (score >= 70) {
    return("中等")
  } else if (score >= 60) {
    return("及格")
  } else {
    return("不及格")
  }
}
print(grade_evaluation(85)) 
####################################################################################################################################################################
###repeat
######创建一个无限循环，通常与break语句结合使用，在满足某个条件时跳出循环。
######基本语法
######repeat {
##############循环体
##############if (退出条件) {break}
############################}
###使用repeat实现计数器
count_to_ten<-function() 
{
  i<-1
  repeat{
    print(paste("当前数字:", i))
    i<-i + 1
    if(i>10) {break}
  }
}
count_to_ten()
########################################################################################################################################################################################################################
###return
#######在函数中使用，用于返回函数的结果。
###显式返回值
add_numbers<-function(a, b) 
{
  result<-a+b
  return(result)
}
###多个返回值使用列表
calculate_stats<-function(x) 
{
  mean_val<-mean(x)
  median_val<-median(x)
  sd_val<-sd(x)
  return(list(
    mean = mean_val,
    median = median_val,
    standard_deviation = sd_val)
         )
}