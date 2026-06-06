# ============================================================
# 《R语言实战》第3版 第四章：图形初阶（ggplot2）
# ============================================================


# ============================================================
# 准备工作：加载包
# ============================================================

# 已经安装好相应的R包

library(ggplot2)
library(carData)
library(scales)
library(mosaicData)

data(CPS85, package = "mosaicData")  #CPS85 的官方文档显示它属于 mosaicData
options(digits = 3)


# ============================================================
# 一、基础散点图与 ggplot() / aes()
# ============================================================

# 第 1 题：查看 CPS85 数据集结构
# 使用 str() 查看数据结构
str(CPS85)
#使用 head() 查看前 6 行
head(CPS85)
# 使用 summary() 查看 wage、exper、sex、sector 变量的摘要
summary(CPS85[, c("wage", "exper", "sex", "sector")])


# 第 2 题：使用 ggplot() 创建一个基础图形对象 p：
# 数据集使用CPS85
# x轴映射为exper
# y轴映射为wage
# 只创建对象，不添加图层
# 打印P，观察是否能直接显示散点
p <- ggplot(CPS85, aes(x = exper, y = wage))

# 打印 p：只有数据和映射，没有几何图层，通常不会显示散点
p


# 第 3 题：添加 geom_point()，绘制 exper 与 wage 的散点图
p_point <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point()

p_point


# 第 4 题：所有点固定为蓝色
p_point_blue <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(color = "blue")

p_point_blue


# 第 5 题：点的颜色根据 sex 变量分组显示
p_point_sex_color <- ggplot(CPS85, aes(x = exper, y = wage, color = sex)) +
  geom_point()

p_point_sex_color


# 第 6 题：比较固定颜色和变量映射颜色
# 代码 A：color = "blue" 写在 aes() 外部，表示所有点固定为蓝色，不生成分组图例。
ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(color = "blue")

# 代码 B：color = sex 写在 aes() 内部，表示把颜色映射到 sex 变量，会按性别分组并生成图例。
ggplot(CPS85, aes(x = exper, y = wage, color = sex)) +
  geom_point()


# ============================================================
# 二、geom_point() 参数练习
# ============================================================

# 第 7 题：绘制 exper 与 wage 的散点图，设置透明度、大小和形状
p7 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.5, size = 2, shape = 16)

p7


# 第 8 题：点的颜色和形状都映射到 sex，点的透明度设置为0.7
p8 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex, shape = sex)) +
  geom_point(alpha = 0.7)

p8


# 第 9 题：点的颜色映射到 sector，并输出每个行业类别人数
p9 <- ggplot(CPS85, aes(x = exper, y = wage, color = sector)) +
  geom_point()

p9

table(CPS85$sector)


# 第 10 题：x轴为exper，y轴为wage，颜色映射到 sex，大小映射到 age，透明度设为0.5
p10 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex, size = age)) +
  geom_point(alpha = 0.5)

p10


# ============================================================
# 三、添加拟合线 geom_smooth()
# ============================================================

# 第 11 题：在 exper 与 wage 的散点图上添加默认平滑曲线，并保留默认置信区间
p11 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.5) +
  geom_smooth()

p11


# 第 12 题：在 exper 与 wage 的散点图上添加线性回归拟合线，保留置信区间
p12 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm")

p12


# 第 13 题：去掉线性拟合线的置信区间
p13 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = FALSE)

p13


# 第 14 题：按性别分组的散点图和线性拟合线
p14 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE)

p14


# 第 15 题：color、shape、linetype 都映射到 sex
p15 <- ggplot(CPS85, aes(x = exper, y = wage,
                         color = sex, shape = sex, linetype = sex)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE)

p15


# ============================================================
# 四、分组、颜色、形状和线型
# ============================================================

# 第 16 题：在 ggplot() 的 aes() 中一次性设置多个映射
p16 <- ggplot(CPS85, aes(x = exper, y = wage,
                         color = sex, shape = sex, linetype = sex)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE)

p16


# 第 17 题：使用 scale_color_manual() 自定义颜色
p17 <- p16 +
  scale_color_manual(values = c(
    F = "indianred3",
    M = "cornflowerblue"
  ))

p17


# 第 18 题：使用 scale_shape_manual() 自定义形状
p18 <- p16 +
  scale_shape_manual(values = c(
    F = 16,
    M = 17
  ))

p18


# 第 19 题：使用 scale_linetype_manual() 自定义线型
p19 <- p16 +
  scale_linetype_manual(values = c(
    F = "solid",
    M = "dashed"
  ))

p19


# 第 20 题：合并自定义颜色、点形状和拟合线线型
p20 <- ggplot(CPS85, aes(x = exper, y = wage,
                         color = sex, shape = sex, linetype = sex)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_color_manual(values = c(
    F = "indianred3",
    M = "cornflowerblue"
  )) +
  scale_shape_manual(values = c(
    F = 16,
    M = 17
  )) +
  scale_linetype_manual(values = c(
    F = "solid",
    M = "dashed"
  ))

p20


# ============================================================
# 五、坐标轴、刻度和标签
# ============================================================

# 第 21 题：设置 x 轴刻度
p21 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  scale_x_continuous(breaks = seq(0, 60, 10))

p21


# 第 22 题：设置 y 轴刻度
p22 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  scale_y_continuous(breaks = seq(0, 30, 5))

p22


# 第 23 题：同时设置 x 轴与 y 轴刻度
p23 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  scale_x_continuous(breaks = seq(0, 60, 10)) +
  scale_y_continuous(breaks = seq(0, 30, 5))

p23


# 第 24 题：将 y 轴标签设置为美元格式
p24 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  scale_y_continuous(
    breaks = seq(0, 30, 5),
    labels = scales::dollar
  )

p24


# 第 25 题：添加英文标题和坐标轴标题
p25 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex)) +
  geom_point(alpha = 0.7) +
  labs(
    title = "Relationship between wage and experience",
    subtitle = "Current Population Survey",
    x = "Years of Experience",
    y = "Hourly Wage",
    color = "Gender"
  )

p25


# 第 26 题：将标题和标签改为中文
p26 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex)) +
  geom_point(alpha = 0.7) +
  labs(
    title = "工作年限与工资的关系",
    x = "工作年限",
    y = "时薪",
    color = "性别"
  )

p26


# ============================================================
# 六、分面 facet_wrap()
# ============================================================

# 第 27 题：按照 sector 进行分面
p27 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  facet_wrap(~ sector)

p27


# 第 28 题：在分面图中添加线性拟合线
p28 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  facet_wrap(~ sector)

p28


# 第 29 题：按 sector 分面，并按 sex 设置颜色和形状
p29 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex, shape = sex)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  facet_wrap(~ sector)

p29


# 第 30 题：每行 2 个子图
p30 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex, shape = sex)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  facet_wrap(~ sector, ncol = 2)

p30


# 第 31 题：每个分面的 y 轴自由缩放
p31 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex, shape = sex)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  facet_wrap(~ sector, scales = "free_y")

p31


# 第 32 题：比较固定 y 轴和自由 y 轴
# 代码 A：所有 sector 分面共用相同的坐标轴范围，便于比较不同分面的整体水平。
ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  facet_wrap(~ sector)

# 代码 B：每个 sector 分面的 y 轴可以根据本组数据自动调整，便于观察组内模式，
# 但不同分面之间的 y 值高度不再能直接通过位置比较。
ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  facet_wrap(~ sector, scales = "free_y")


# ============================================================
# 七、主题 theme 与图形外观
# ============================================================

# 第 33 题：使用 theme_bw()
p33 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  theme_bw()

p33


# 第 34 题：使用 theme_minimal()
p34 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  theme_minimal()

p34


# 第 35 题：使用 theme_classic()，生成 p_classic
p_classic <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  theme_classic()

p_classic


# 第 36 题：标题居中
p36 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  labs(title = "Wage and Experience") +
  theme(plot.title = element_text(hjust = 0.5))

p36


# 第 37 题：图例放在底部
p37 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex)) +
  geom_point(alpha = 0.7) +
  theme(legend.position = "bottom")

p37


# 第 38 题：去掉图例
p38 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex)) +
  geom_point(alpha = 0.7) +
  theme(legend.position = "none")

p38


# 第 39 题：生成一张完整图形
p39 <- ggplot(CPS85, aes(x = exper, y = wage,
                         color = sex, shape = sex, linetype = sex)) +
  geom_point(alpha = 0.7, size = 1.5) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_x_continuous(breaks = seq(0, 60, 10)) +
  scale_y_continuous(
    breaks = seq(0, 30, 5),
    labels = scales::dollar
  ) +
  scale_color_manual(values = c(
    F = "indianred3",
    M = "cornflowerblue"
  )) +
  scale_shape_manual(values = c(
    F = 16,
    M = 17
  )) +
  scale_linetype_manual(values = c(
    F = "solid",
    M = "dashed"
  )) +
  labs(
    title = "Relationship between wage and experience",
    subtitle = "Current Population Survey",
    x = "Years of Experience",
    y = "Hourly Wage",
    color = "Gender",
    shape = "Gender",
    linetype = "Gender"
  ) +
  theme_bw() +
  theme(legend.position = "bottom")

p39

#==========================================
# 八、保存图形 ggsave()
# ============================================================

# 第 40 题：将第 39 题图形保存为 PNG 文件
ggsave(
  filename = "wage_experience.png",
  plot = p39,
  width = 8,
  height = 5,
  dpi = 300
)


# 第 41 题：将第 39 题图形保存为 PDF 文件
ggsave(
  filename = "wage_experience.pdf",
  plot = p39,
  width = 8,
  height = 5
)


# 第 42 题：查看当前工作目录
getwd()


# 第 43 题：查看当前目录中是否存在指定文件
list.files(pattern = "wage_experience\\.(png|pdf)$")

# 也可以使用下面的代码分别判断文件是否存在：
file.exists("wage_experience.png")
file.exists("wage_experience.pdf")


# ============================================================
# 九、常见错误修改题
# ============================================================

# 第 44 题：修正逗号位置错误，并将 label 改为 labels
p44 <- ggplot(data = CPS85,
              mapping = aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  scale_x_continuous(breaks = seq(0, 60, 10)) +
  scale_y_continuous(
    breaks = seq(0, 30, 5),
    labels = scales::dollar
  )

p44


# 第 45 题：把 labels = scales::dollar 放入 scale_y_continuous() 内部
p45 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point() +
  scale_y_continuous(
    breaks = seq(0, 30, 5),
    labels = scales::dollar
  )

p45


# 第 46 题：颜色固定为红色，color 应写在 aes() 外部
p46 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point(color = "red")

p46


# 第 47 题：颜色根据 sex 分组，color = sex 应写在 aes() 内部
p47 <- ggplot(CPS85, aes(x = exper, y = wage, color = sex)) +
  geom_point()

p47


# 第 48 题：facet_wrap() 中需要使用公式形式 ~ sector
p48 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point() +
  facet_wrap(~ sector)

p48


# 第 49 题：使用 method = "lm" 和 se = FALSE
p49 <- ggplot(CPS85, aes(x = exper, y = wage)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE)

p49


# 第 50 题：修正 scale_y_continuous() 的括号和 labels 参数，并形成规范图形
p50 <- ggplot(data = CPS85,
              mapping = aes(x = exper, y = wage,
                            color = sex, shape = sex, linetype = sex)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_x_continuous(breaks = seq(0, 60, 10)) +
  scale_y_continuous(
    breaks = seq(0, 30, 5),
    labels = scales::dollar
  ) +
  scale_color_manual(values = c(
    F = "indianred3",
    M = "cornflowerblue"
  )) +
  facet_wrap(~ sector) +
  theme_bw()

p50


# ============================================================
# 十、综合代码练习
# ============================================================

# 第 51 题：绘制综合图并保存为 final_plot.png
p51 <- ggplot(CPS85, aes(x = exper, y = wage,
                         color = sex, shape = sex, linetype = sex)) +
  geom_point(alpha = 0.7, size = 1.5) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_x_continuous(breaks = seq(0, 60, 10)) +
  scale_y_continuous(
    breaks = seq(0, 30, 5),
    labels = scales::dollar
  ) +
  scale_color_manual(values = c(
    F = "indianred3",
    M = "cornflowerblue"
  )) +
  facet_wrap(~ sector) +
  theme_bw() +
  labs(
    title = "Wage and Experience by Sector",
    subtitle = "CPS85 data",
    x = "Years of Experience",
    y = "Hourly Wage",
    color = "Gender",
    shape = "Gender",
    linetype = "Gender"
  )

p51

ggsave(
  filename = "final_plot.png",
  plot = p51,
  width = 8,
  height = 5,
  dpi = 300
)


# 第 52 题：筛选 wage <= 30 的样本，生成 CPS85_sub
nrow(CPS85)

CPS85_sub <- subset(CPS85, wage <= 30)

nrow(CPS85_sub)

p52 <- ggplot(CPS85_sub, aes(x = exper, y = wage)) +
  geom_point(alpha = 0.7) +
  labs(
    title = "Wage and Experience after filtering wage <= 30",
    x = "Years of Experience",
    y = "Hourly Wage"
  ) +
  theme_bw()

p52


# 第 53 题：使用 CPS85_sub 绘制按 sex 分组的线性拟合图
p53 <- ggplot(CPS85_sub, aes(x = exper, y = wage,
                             color = sex, shape = sex)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Wage and Experience by Gender",
    x = "Years of Experience",
    y = "Hourly Wage",
    color = "Gender",
    shape = "Gender"
  ) +
  theme_minimal()

p53


# 第 54 题：使用 CPS85_sub 绘制按 sector 分面的图，并保存
p54 <- ggplot(CPS85_sub, aes(x = exper, y = wage, color = sex)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  facet_wrap(~ sector, ncol = 2) +
  labs(
    title = "Wage and Experience by Sector",
    subtitle = "Filtered data: wage <= 30",
    x = "Years of Experience",
    y = "Hourly Wage",
    color = "Gender"
  ) +
  theme_bw()

p54

ggsave(
  filename = "facet_wage_sector.png",
  plot = p54,
  width = 8,
  height = 6,
  dpi = 300
)


# 第 55 题：自行选择一个数值型变量作为 x 轴，wage 作为 y 轴
# 这里选择 age 作为 x 轴。
p55 <- ggplot(CPS85, aes(x = age, y = wage)) +
  geom_point(alpha = 0.7) +
  geom_smooth(method = "lm") +
  labs(
    title = "Relationship between wage and age",
    subtitle = "CPS85 data",
    x = "Age",
    y = "Hourly Wage"
  ) +
  theme_bw()
 
p55

