library(here)
library(tidyverse)
library(devtools)
devtools::install_github('Mikata-Project/ggthemr')
setwd(here::here())
data  <- read.csv(here("data", "social_media_data.csv"))


## 1. check the data
head(data)

glimpse(data)# 查看数据结构

## 2. dataclean procedure
# 删除缺失值
data <- na.omit(data)
# 移除 "NonExistingPlatform"
data <- data[data$platform != "NonExistingPlatform", ]
# 数值型数据转换
data$likes <- as.integer(data$likes)
data$shares <- as.integer(data$shares)
data$comments <- as.integer(data$comments)
data$views <- as.integer(data$views)
data$date <- as.Date(data$date, format = "%Y-%m-%d")# 转换日期格式
# 再次查看数据结构
glimpse(data)

## 3.visual

# scatterplot
# 创建一个颜色映射表
platform_colors <- c(
  "Twitter" = "blue",  "Facebook" = "red",  "Instagram" = "green"
)
plot(
  x = data$comments,   y = data$likes,
  col = platform_colors[data$platform],
  pch = 19,   cex = 0.8,
  main = "点赞数与评论数的关系（按平台分组）",
  xlab = "评论数 (Comments)",   ylab = "点赞数 (Likes)"
)
legend("topright", legend = unique(data$platform), 
       col = platform_colors[data$platform], pch = 19)

# 使用 ggplot2 绘制散点图，并添加平滑曲线
ggplot(data, aes(x = likes, y = comments, color = platform)) +
  geom_point(alpha = 0.6, size = 2) +  # 添加散点图
  geom_smooth(method = "loess", se = FALSE) +  # 添加平滑曲线
  labs(title = "点赞数与评论数的关系（按平台分组，带平滑曲线）",
       x = "点赞数 (Likes)",
       y = "评论数 (Comments)",
       color = "平台") +  # 添加标题和轴标签
  theme_minimal() +  # 使用简洁的主题
  theme(plot.title = element_text(hjust = 0.5))  # 居中标题

# 按平台和日期分组，计算平均点赞数
data_grouped <- aggregate(likes ~ platform + date, data, mean)
# 使用 ggplot2 绘制折线图
ggplot(data_grouped, aes(x = date, y = likes, color = platform)) +
  geom_line() +  # 添加折线图
  geom_point() +  # 添加数据点
  labs(title = "不同平台上平均点赞数随时间的变化",
       x = "日期",
       y = "平均点赞数",
       color = "平台") +  # 添加标题和轴标签
  theme_minimal() +  # 使用简洁的主题
  theme(plot.title = element_text(hjust = 0.5))  # 居中标题

# 使用 ggplot2 绘制折线图，并按平台分面
ggplot(data_grouped, aes(x = date, y = likes)) +
  geom_line() +  # 添加折线图
  geom_point() +  # 添加数据点
  facet_wrap(~ platform, scales = "free_y") +  # 按平台分面
  labs(title = "不同平台上平均点赞数随时间的变化（分面）",
       x = "日期",
       y = "平均点赞数") +  # 添加标题和轴标签
  theme_minimal() +  # 使用简洁的主题
  theme(plot.title = element_text(hjust = 0.5))  # 居中标题

# 计算每个平台的平均点赞数
platform_likes <- aggregate(likes ~ platform, data,mean)

# 按平均点赞数降序排序
platform_likes <- platform_likes[order(-platform_likes$likes), ]

# 绘制条形图
ggplot(platform_likes, aes(x = reorder(platform, -likes), y = likes, fill = platform)) +
  geom_bar(stat = "identity") +
  theme_minimal() +
  labs(title = "Average Likes per Platform",
       x = "Platform",
       y = "Average Likes") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# 计算每个平台的不同帖子类型的平均点赞数
platform_post_likes <- aggregate(likes ~ platform + post_type, data, mean)

# 绘制堆叠条形图
ggplot(platform_post_likes, aes(x = platform, y = likes, fill = post_type)) +
  geom_bar(stat = "identity", position = "stack") +
  theme_minimal() +
  labs(title = "Average Likes per Platform by Post Type",
       x = "Platform",
       y = "Average Likes",
       fill = "Post Type") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
