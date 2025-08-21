FROM php:7.4-fpm-alpine

# 更换为阿里云镜像源以加速下载
RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g' /etc/apk/repositories

# 安装PHP扩展
RUN docker-php-ext-install pdo pdo_mysql mysqli

# 设置工作目录
WORKDIR /var/www/html

# 启动命令
CMD ["php-fpm"]