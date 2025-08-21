<?php
phpinfo();

// 测试MySQL连接
try {
    $pdo = new PDO(
        'mysql:host=mysql;dbname=app_db',
        'app_user',
        'app_password'
    );
    echo "<h2>MySQL连接成功!</h2>";
} catch (PDOException $e) {
    echo "<h2>MySQL连接失败: " . $e->getMessage() . "</h2>";
}
