# PHP Dev Environment with Docker

一个基于 Docker 的轻量级 PHP 开发环境，支持 PHP-FPM、Nginx 和 MySQL，专为 VSCode 远程开发设计。

LNMP 代表 Linux/Nginx/MySQL/PHP

## 特性

- PHP 7.4 + Nginx + MySQL 5.7 环境
- 通过 Docker Compose 快速部署
- 预配置 VSCode 远程开发支持
- 支持代码热重载（文件修改即时生效）
- 数据持久化存储
- 完整的 PHP MySQL 扩展支持

## 目录结构

```
.
├── docker-compose.yml      # Docker 服务编排配置
├── Dockerfile              # PHP 镜像构建文件
├── nginx/
│   └── conf/
│       └── app.conf        # Nginx 配置文件
├── php/
│   └── php.ini             # PHP 配置文件
├── www/                    
│   └── index.php           # 默认网站根目录
├── mysql/
│   └── data/               # MySQL 数据持久化目录
└── logs/
    └── nginx/              # Nginx 日志目录
```

## 快速开始

### 1. 克隆项目

```bash
git clone <项目地址>
cd <项目目录>
```

### 2. 启动服务

```bash
docker-compose up -d
```

首次运行会构建环境，可能需要一些时间。

### 3. 访问应用

打开浏览器访问 `http://localhost:8181` 查看 PHP 信息页面。

### 4. 数据库连接

项目已预配置数据库连接，可以通过以下参数连接：

- Host: `mysql`
- Database: `app_db`
- Username: `app_user`
- Password: `app_password`

## 自定义配置

### 修改端口

在 `docker-compose.yml` 中修改 Nginx 的端口映射：

```yaml
ports:
  - "8181:80"  # 将 8181 修改为你想要的端口
```

### 添加 PHP 扩展

在 `Dockerfile` 中添加需要的 PHP 扩展：

```dockerfile
RUN docker-php-ext-install pdo pdo_mysql mysqli <其他扩展>
```

### 修改 PHP 配置

编辑 `php/php.ini` 文件来修改 PHP 配置。

## 常见问题

### 1. 如何解决下载速度慢的问题？

项目已配置阿里云镜像源加速，如果仍然较慢，可以尝试：

1. 修改 `Dockerfile` 中的镜像源地址为其他国内镜像源
2. 使用本地网络环境更好的时段进行构建

### 2. 如何连接数据库？

使用以下 PHP 代码连接数据库：

```php
try {
    $pdo = new PDO(
        'mysql:host=mysql;dbname=app_db',
        'app_user',
        'app_password'
    );
    echo "数据库连接成功";
} catch (PDOException $e) {
    echo "数据库连接失败: " . $e->getMessage();
}
```

### 3. 如何查看日志？

Nginx 日志保存在 `logs/nginx/` 目录中。

## 停止和清理

### 停止服务

```bash
docker-compose down
```

### 停止并删除数据卷

```bash
docker-compose down -v
```

注意：这将删除 MySQL 数据。

## 贡献

欢迎提交 Issue 和 Pull Request 来改进这个项目。

## 许可证

[MIT](LICENSE)