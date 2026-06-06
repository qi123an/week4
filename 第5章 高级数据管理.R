############################################################
# 第五章 高级数据管理：代码整理版
############################################################


############################################################
# 5.1 一个数据处理难题
############################################################

# 问题背景：
# 一组学生参加了数学、科学和英语考试。
# 三科分值范围不同，不能直接相加或求平均。
# 目标：
#   1. 建立学生成绩数据框；
#   2. 对不同科目成绩进行标准化；
#   3. 计算综合得分；
#   4. 根据综合得分划分等级；
#   5. 拆分姓名；
#   6. 按姓氏和名字排序。

options(digits = 3)

students <- data.frame(
  id = 1:10,
  name = c(
    "John Davis", "Angela Williams", "Bullwinkle Moose",
    "David Jones", "Janice Markhammer", "Cheryl Cushing",
    "Reuven Ytzahak", "Greg Knox", "Joel England",
    "Mary Rayburn"
  ),
  math = c(502, 600, 412, 358, 495, 512, 410, 625, 573, 522),
  science = c(95, 99, 80, 82, 75, 85, 80, 95, 89, 86),
  english = c(25, 22, 18, 15, 20, 28, 15, 30, 27, 18),
  group = rep(c("A班", "B班"), each = 5),
  stringsAsFactors = FALSE
)

students


############################################################
# 5.2 数值处理函数和字符处理函数
############################################################


############################################################
# 5.2.1 数学函数
############################################################

# 常见数学函数示例
x <- c(-4, 9, 16, 25)

abs(x)               # 绝对值
sqrt(abs(x))         # 平方根
log(c(1, 10, 100))   # 自然对数
log10(c(1, 10, 100)) # 常用对数
round(3.14159, 2)    # 保留两位小数
ceiling(3.475)       # 向上取整
floor(3.475)         # 向下取整
trunc(5.99)          # 向 0 方向截断
signif(3.475, 2)     # 保留 2 位有效数字
exp(2.3026)          # 指数函数

# 在数据框中新增变量
students$total_math_english <- students$math + students$english
students$average_math_english <- round(students$total_math_english / 2, 1)

students


############################################################
# 5.2.2 统计函数
############################################################

score <- students$math

mean(score)       # 平均数
median(score)     # 中位数
sd(score)         # 标准差
var(score)        # 方差
mad(score)        # 绝对中位差
range(score)      # 最小值和最大值
diff(range(score))# 极差
sum(score)        # 求和
min(score)        # 最小值
max(score)        # 最大值
summary(score)    # 描述性统计摘要
quantile(score, probs = c(0.25, 0.5, 0.75)) # 四分位数

# 处理缺失值
x_missing <- c(80, 90, NA, 75)

mean(x_missing)                # 含有 NA 时返回 NA
mean(x_missing, na.rm = TRUE)  # 忽略 NA 后计算平均值

# 均值和标准差的手工计算
x <- c(1, 2, 3, 4, 5, 6, 7, 8)

# 快捷方式
mean(x)
sd(x)

# 手工方式
n <- length(x)
mean_x <- sum(x) / n
css <- sum((x - mean_x)^2)
sd_x <- sqrt(css / (n - 1))

mean_x
sd_x

# 数据标准化
score_matrix <- students[, c("math", "science", "english")]

z_score_matrix <- scale(score_matrix)
z_score_matrix

# 检查标准化后的均值和标准差
apply(z_score_matrix, 2, mean)
apply(z_score_matrix, 2, sd)

# 对指定变量进行任意均值和标准差的标准化
# 例如：把数学成绩转换成均值为 50、标准差为 10 的新分数
students$math_standard_50_10 <- as.numeric(scale(students$math) * 10 + 50)

students


############################################################
# 5.2.3 概率函数
############################################################

# R 中概率函数常见前缀：
#   d：密度函数
#   p：累积分布函数
#   q：分位数函数
#   r：随机数生成函数

dnorm(0)                         # 标准正态分布在 0 处的密度
pnorm(1.96)                      # P(Z <= 1.96)
qnorm(0.975)                     # 标准正态分布 97.5% 分位数
rnorm(5, mean = 0, sd = 1)       # 生成 5 个标准正态随机数

# 二项分布
dbinom(3, size = 10, prob = 0.5) # 10 次试验中成功 3 次的概率
pbinom(3, size = 10, prob = 0.5) # 成功次数小于等于 3 的概率
rbinom(5, size = 10, prob = 0.5) # 生成 5 个二项分布随机数

# 泊松分布
dpois(2, lambda = 3)
ppois(2, lambda = 3)
rpois(5, lambda = 3)

# 均匀分布
runif(5)
runif(5, min = 10, max = 20)

# 设定随机数种子，使结果可复现
set.seed(1234)
runif(5)

set.seed(1234)
runif(5)

# 生成多元正态数据
# 原笔记使用 MultiRNG 包中的 draw.d.variate.normal()。
# 为了提高脚本可运行性，这里优先使用 MASS::mvrnorm()。
# 如果没有安装 MASS，请先运行 install.packages("MASS")。
if (requireNamespace("MASS", quietly = TRUE)) {
  set.seed(1234)

  mean_vec <- c(230.7, 146.7, 3.6)

  sigma_mat <- matrix(
    c(
      15360.8, 6721.2, -47.1,
      6721.2, 4700.9, -16.5,
      -47.1, -16.5, 0.3
    ),
    nrow = 3,
    ncol = 3,
    byrow = TRUE
  )

  mydata <- MASS::mvrnorm(
    n = 500,
    mu = mean_vec,
    Sigma = sigma_mat
  )

  mydata <- as.data.frame(mydata)
  names(mydata) <- c("y", "x1", "x2")

  dim(mydata)
  head(mydata, n = 10)
  summary(mydata)
} else {
  message("未安装 MASS 包，请先运行 install.packages('MASS') 再执行多元正态数据示例。")
}


############################################################
# 5.2.4 字符处理函数
############################################################

student_names <- students$name

nchar(student_names)            # 每个姓名的字符数
substr(student_names, 1, 3)     # 提取前 3 个字符
tolower(student_names)          # 转小写
toupper(student_names)          # 转大写
gsub(" ", "_", student_names)   # 把空格替换成下划线

# grep() 搜索匹配位置
grep("John", student_names, fixed = TRUE)

# grepl() 返回 TRUE/FALSE，常用于筛选
students[grepl("J", students$name), ]

# strsplit() 拆分姓名
name_list <- strsplit(students$name, " ")
name_list

# 提取名和姓
first_name <- sapply(name_list, "[", 1)
last_name <- sapply(name_list, "[", 2)

first_name
last_name

# 拼接编号
students$student_id <- paste("S", students$id, sep = "")

# 更推荐的写法：sprintf()，可以补齐位数
students$student_id_3digit <- sprintf("S%03d", students$id)

students


############################################################
# 5.2.5 其他实用函数
############################################################

x <- c(3, 1, 4, 1, 5, NA)

length(x)                  # 长度
seq(from = 1, to = 10, by = 2)
rep(1:3, times = 2)
sort(x, na.last = TRUE)    # 排序
unique(x)                  # 去重
duplicated(x)              # 判断是否重复
is.na(x)                   # 判断是否缺失
which(x > 3)               # 返回满足条件的位置

# cut()：将连续变量分组
students$math_level <- cut(
  students$math,
  breaks = 3,
  labels = c("低", "中", "高"),
  ordered_result = TRUE
)

students[, c("name", "math", "math_level")]

# complete.cases()：筛选完整数据
complete.cases(students)
students_complete <- students[complete.cases(students), ]

# order()：排序数据框
students_ordered_by_math <- students[order(students$math, decreasing = TRUE), ]

students_ordered_by_math

# cat()：输出文字
cat("学生人数：", nrow(students), "\n")
cat("数学平均分：", mean(students$math), "\n")


############################################################
# 5.2.6 将函数应用于矩阵和数据框
############################################################

# apply()：对矩阵按行或按列应用函数
m <- matrix(1:12, nrow = 3)

m
apply(m, 1, mean) # 按行求均值
apply(m, 2, mean) # 按列求均值

# 对学生成绩数据进行批量计算
scores <- students[, c("math", "science", "english")]

sapply(scores, mean)
sapply(scores, sd)
sapply(scores, summary)

# apply() 的扩展示例
set.seed(1234)
my_matrix <- matrix(rnorm(30), nrow = 6)

my_matrix
apply(my_matrix, 1, mean)
apply(my_matrix, 2, mean)
apply(my_matrix, 2, mean, trim = 0.2) # 计算每列截尾均值

# lapply() 返回列表
lapply(scores, mean)

# sapply() 尝试简化结果
sapply(scores, mean)

# tapply() 按分组计算
tapply(students$math, students$group, mean)
tapply(students$english, students$group, sd)


############################################################
# 5.2.7 数据处理难题的一套解决方案
############################################################

# 重新建立一个与原笔记更接近的数据框
options(digits = 2)

Student <- c(
  "John Davis", "Angela Williams", "Bullwinkle Moose",
  "David Jones", "Janice Markhammer", "Cheryl Cushing",
  "Reuven Ytzahak", "Greg Knox", "Joel England",
  "Mary Rayburn"
)

Math <- c(502, 600, 412, 358, 495, 512, 410, 625, 573, 522)
Science <- c(95, 99, 80, 82, 75, 85, 80, 95, 89, 86)
English <- c(25, 22, 18, 15, 20, 28, 15, 30, 27, 18)

roster <- data.frame(
  Student,
  Math,
  Science,
  English,
  stringsAsFactors = FALSE
)

# 第一步：对三科成绩标准化
z <- scale(roster[, c("Math", "Science", "English")])

# 第二步：计算综合得分
score <- apply(z, 1, mean)

roster <- cbind(roster, score)

# 第三步：根据综合得分的百分位数划分等级
grade_cutoffs <- quantile(roster$score, probs = c(0.8, 0.6, 0.4, 0.2))

grade_cutoffs

roster$grade <- NA

roster$grade[score >= grade_cutoffs[1]] <- "A"
roster$grade[score < grade_cutoffs[1] & score >= grade_cutoffs[2]] <- "B"
roster$grade[score < grade_cutoffs[2] & score >= grade_cutoffs[3]] <- "C"
roster$grade[score < grade_cutoffs[3] & score >= grade_cutoffs[4]] <- "D"
roster$grade[score < grade_cutoffs[4]] <- "F"

# 第四步：拆分姓名
name_split <- strsplit(roster$Student, " ")

Firstname <- sapply(name_split, "[", 1)
Lastname <- sapply(name_split, "[", 2)

roster <- cbind(Firstname, Lastname, roster[, -1])

# 第五步：按照姓氏和名字排序
roster <- roster[order(roster$Lastname, roster$Firstname), ]

roster

# 扩展：把上面的流程封装成一个函数，方便重复使用
grade_students <- function(data,
                           name_col = "Student",
                           score_cols = c("Math", "Science", "English"),
                           grade_labels = c("A", "B", "C", "D", "F")) {
  # 参数说明：
  #   data：包含姓名和各科成绩的数据框
  #   name_col：姓名列名
  #   score_cols：需要合成综合分的成绩列名
  #   grade_labels：从高到低的等级标签

  z <- scale(data[, score_cols])
  composite_score <- apply(z, 1, mean, na.rm = TRUE)

  cutoffs <- quantile(
    composite_score,
    probs = c(0.8, 0.6, 0.4, 0.2),
    na.rm = TRUE
  )

  grade <- rep(NA_character_, length(composite_score))
  grade[composite_score >= cutoffs[1]] <- grade_labels[1]
  grade[composite_score < cutoffs[1] & composite_score >= cutoffs[2]] <- grade_labels[2]
  grade[composite_score < cutoffs[2] & composite_score >= cutoffs[3]] <- grade_labels[3]
  grade[composite_score < cutoffs[3] & composite_score >= cutoffs[4]] <- grade_labels[4]
  grade[composite_score < cutoffs[4]] <- grade_labels[5]

  name_split <- strsplit(data[[name_col]], " ")
  first_name <- sapply(name_split, "[", 1)
  last_name <- sapply(name_split, "[", 2)

  result <- data.frame(
    Firstname = first_name,
    Lastname = last_name,
    data[, setdiff(names(data), name_col), drop = FALSE],
    score = composite_score,
    grade = grade,
    stringsAsFactors = FALSE
  )

  result <- result[order(result$Lastname, result$Firstname), ]

  rownames(result) <- NULL
  return(result)
}

roster2 <- data.frame(
  Student = Student,
  Math = Math,
  Science = Science,
  English = English,
  stringsAsFactors = FALSE
)

grade_students(roster2)


############################################################
# 5.3 控制流
############################################################


############################################################
# 5.3.1 重复和循环
############################################################

# for 循环
for (i in 1:10) {
  print("Hello")
}

# 对多个变量批量计算均值
score_vars <- c("math", "science", "english")

for (v in score_vars) {
  cat(v, "的平均值是：", mean(students[[v]], na.rm = TRUE), "\n")
}

# while 循环
i <- 10

while (i > 0) {
  print("Hello")
  i <- i - 1
}

# 扩展：用循环生成多个新变量
for (v in score_vars) {
  new_var_name <- paste0(v, "_z")
  students[[new_var_name]] <- as.numeric(scale(students[[v]]))
}

students


############################################################
# 5.3.2 条件执行
############################################################

# if 结构
grade <- c("A", "B", "C", "D", "F")

if (is.character(grade)) {
  grade <- as.factor(grade)
}

grade

# if-else 结构
if (!is.factor(grade)) {
  grade <- as.factor(grade)
} else {
  print("grade already is a factor")
}

# ifelse() 向量化条件判断
score <- students$math

outcome <- ifelse(score >= 500, "Passed", "Failed")

data.frame(
  name = students$name,
  math = students$math,
  outcome = outcome,
  stringsAsFactors = FALSE
)

# 多条件嵌套 ifelse()
math_comment <- ifelse(
  students$math >= 600, "优秀",
  ifelse(students$math >= 500, "良好", "需要提高")
)

data.frame(
  name = students$name,
  math = students$math,
  comment = math_comment,
  stringsAsFactors = FALSE
)

# switch() 示例
get_feeling_message <- function(feeling) {
  switch(
    feeling,
    happy = "I am glad you are happy",
    afraid = "There is nothing to fear",
    sad = "Cheer up",
    angry = "Calm down now",
    "Unknown feeling"
  )
}

feelings <- c("sad", "afraid", "happy", "angry", "confused")

for (f in feelings) {
  cat(f, ":", get_feeling_message(f), "\n")
}


############################################################
# 5.4 用户自定义函数
############################################################

# 自定义函数的基本格式：
# 函数名 <- function(参数) {
#   函数体
# }

# 示例 1：计算标准分
z_score <- function(x) {
  (x - mean(x, na.rm = TRUE)) / sd(x, na.rm = TRUE)
}

z_score(students$math)

# 示例 2：返回多个统计量
my_summary <- function(x) {
  c(
    mean = mean(x, na.rm = TRUE),
    sd = sd(x, na.rm = TRUE),
    min = min(x, na.rm = TRUE),
    max = max(x, na.rm = TRUE),
    n = sum(!is.na(x))
  )
}

my_summary(students$math)

# 应用到数据框多列
sapply(students[, c("math", "science", "english")], my_summary)

# 扩展：带参数的函数
pass_or_fail <- function(x, cutoff = 500) {
  ifelse(x >= cutoff, "Passed", "Failed")
}

students$math_result <- pass_or_fail(students$math, cutoff = 500)

students[, c("name", "math", "math_result")]

# 扩展：检查输入是否合法
safe_mean <- function(x, na_rm = TRUE) {
  if (!is.numeric(x)) {
    stop("x 必须是数值型向量")
  }

  mean(x, na.rm = na_rm)
}

safe_mean(students$math)


############################################################
# 5.5 数据重塑
############################################################


############################################################
# 5.5.1 转置
############################################################

# t() 可以对矩阵或数据框进行转置。
# 注意：如果数据框中同时包含字符型和数值型变量，
# 转置后可能统一转换为字符型。

cars <- mtcars[1:5, 1:4]

cars
t(cars)

# 扩展：给转置后的数据转换为数据框
cars_t <- as.data.frame(t(cars))

cars_t


############################################################
# 5.5.2 将宽表数据集转换为长表数据集
############################################################

data_wide <- data.frame(
  ID = c("FR", "BE", "GER"),
  Country = c("France", "Belgium", "Germany"),
  LExp1990 = c(77.0, 76.1, 75.3),
  LExp2000 = c(79.2, 77.8, 78.2),
  LExp2010 = c(81.8, 80.3, 80.5),
  stringsAsFactors = FALSE
)

data_wide

# 原笔记使用 tidyr::gather()。
# 现在 tidyr 更推荐使用 pivot_longer()。
# 下面优先使用 pivot_longer()；如果 tidyr 没安装，会提示安装。
if (requireNamespace("tidyr", quietly = TRUE)) {
  data_long <- tidyr::pivot_longer(
    data_wide,
    cols = c(LExp1990, LExp2000, LExp2010),
    names_to = "Variable",
    values_to = "Life_Exp"
  )

  data_long

  # 扩展：从变量名 LExp1990 中提取年份
  data_long$Year <- as.integer(gsub("LExp", "", data_long$Variable))

  data_long
} else {
  message("未安装 tidyr 包，请先运行 install.packages('tidyr') 再执行宽表转长表示例。")
}


############################################################
# 5.5.3 将长表数据集转换为宽表数据集
############################################################

if (exists("data_long") && requireNamespace("tidyr", quietly = TRUE)) {
  data_wide_again <- tidyr::pivot_wider(
    data_long,
    id_cols = c(ID, Country),
    names_from = Variable,
    values_from = Life_Exp
  )

  data_wide_again
}

# 如果想使用笔记中的旧函数 gather()/spread()，写法如下：
# library(tidyr)
#
# data_long_old <- gather(
#   data_wide,
#   key = "Variable",
#   value = "Life_Exp",
#   c(LExp1990, LExp2000, LExp2010)
# )
#
# data_wide_old <- spread(
#   data_long_old,
#   key = Variable,
#   value = Life_Exp
# )


############################################################
# 5.6 数据汇总
############################################################


############################################################
# 5.6.1 使用 aggregate() 汇总数据
############################################################

options(digits = 3)

aggdata <- aggregate(
  mtcars,
  by = list(mtcars$cyl, mtcars$gear),
  FUN = mean,
  na.rm = TRUE
)

aggdata


############################################################
# 5.6.2 改进后的 aggregate() 写法
############################################################

aggdata2 <- aggregate(
  mtcars[-c(2, 10)],
  by = list(
    Cylinders = mtcars$cyl,
    Gears = mtcars$gear
  ),
  FUN = mean,
  na.rm = TRUE
)

aggdata2

# 扩展：只汇总部分变量
aggdata3 <- aggregate(
  mtcars[, c("mpg", "disp", "hp", "wt")],
  by = list(
    Cylinders = mtcars$cyl,
    Gears = mtcars$gear
  ),
  FUN = mean,
  na.rm = TRUE
)

aggdata3


############################################################
# 5.6.3 使用 dplyr 包汇总数据
############################################################

# 如果没有安装 dplyr，请先运行 install.packages("dplyr")。
if (requireNamespace("dplyr", quietly = TRUE)) {
  library(dplyr)

  # 原笔记写法：summarise_all()
  mtcars %>%
    group_by(cyl, gear) %>%
    summarise_all(list(mean), na.rm = TRUE)

  # 更现代的写法：summarise(across())
  mtcars %>%
    group_by(cyl, gear) %>%
    summarise(
      across(
        .cols = where(is.numeric),
        .fns = ~ mean(.x, na.rm = TRUE)
      ),
      .groups = "drop"
    )

  # 扩展：同时计算均值、标准差和样本量
  mtcars %>%
    group_by(cyl, gear) %>%
    summarise(
      mpg_mean = mean(mpg, na.rm = TRUE),
      mpg_sd = sd(mpg, na.rm = TRUE),
      hp_mean = mean(hp, na.rm = TRUE),
      n = dplyr::n(),
      .groups = "drop"
    )
} else {
  message("未安装 dplyr 包，请先运行 install.packages('dplyr') 再执行 dplyr 汇总示例。")
}


############################################################
# 5.6.4 数据汇总的常见函数
############################################################

# 对学生成绩做汇总
student_summary <- data.frame(
  variable = c("math", "science", "english"),
  mean = sapply(students[, c("math", "science", "english")], mean, na.rm = TRUE),
  median = sapply(students[, c("math", "science", "english")], median, na.rm = TRUE),
  sd = sapply(students[, c("math", "science", "english")], sd, na.rm = TRUE),
  min = sapply(students[, c("math", "science", "english")], min, na.rm = TRUE),
  max = sapply(students[, c("math", "science", "english")], max, na.rm = TRUE),
  row.names = NULL
)

student_summary

# 按班级汇总
aggregate(
  students[, c("math", "science", "english")],
  by = list(group = students$group),
  FUN = mean,
  na.rm = TRUE
)

savehistory(file = paste0("chenqian_week4_R_history_", format(Sys.time(), "%Y%m%d_%H%M%S"), ".Rhistory"))
