<div align="center">
<h1>appauth4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-NA-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

appauth4cj 库，帮助应用安全地实现用户登录和访问受保护资源的功能。
它遵循 OAuth 2.0 和 OpenID Connect 这两个业界标准协议。

### 效果展示

### 特性

- 🚀 帮助用户通过第三方服务（如 微信账号、华为账号等）登录你的应用
- 🚀 获取访问用户数据的权限，比如获取用户的邮箱、头像等信息
- 🚀 自动存储和管理访问令牌,自动处理令牌刷新
- 🚀 支持兼容 OAuth 2.0/OpenID Connect 的服务

## 软件架构

### OAuth 2.0

![img.png](doc/assets/img.png)

注：图片来自华为账号服务OAuth 2.0鉴权说明文档

### 具体步骤

1. **用户点击登录按钮**：用户在你的应用中点击"使用 华为账号 登录"

2. **打开浏览器进行认证**：AppAuth 自动打开 华为账号 的登录页面

3. **用户输入凭据**：用户在页面输入用户名和密码

4. **获取授权码**：登录成功后，华为账号服务器 返回一个临时的授权码给你的应用

5. **换取访问令牌**：AppAuth 使用授权码向 华为账号服务器 换取访问令牌

6. **访问用户信息**：使用访问令牌获取用户信息（如姓名、邮箱等）

7. **自动刷新令牌**：当令牌过期时，自动刷新获取新令牌

注：如果应用没有对应的服务器，步骤可以参考下图，用账号密码和随机编码直接像账号服务器请求授权

![img_1.png](doc/assets/img_1.png)

### OpenID Connect

OpenID Connect 在OAuth2.0协议上完善了身份认证

只使用 OAuth2.0 时的请求和响应结构结构，授权服务器正常返回令牌

请求

    POST /token HTTP/1.1
    Host: oauth2.googleapis.com
    Content-Type: application/x-www-form-urlencoded
    code=xxxxxxxxxxx&
    client_id=your_client_id&
    client_secret=your_client_secret_only_known_by_server&
    redirect_uri=https%3A//oauth2.example.com/code
    
响应

    HTTP/1.1 200 OK
    Content-Type: application/json
    Cache-Control: no-store
    Pragma: no-cache

    {
    "access_token": "dasdqwdqd",
    "token_type": "Bearer",
    "refresh_token": "casdqwfw",
    "expires_in": 3600
    }


增加OpenID Connect后，请求和响应都有改变，授权服务器会多返回ID令牌

请求

    POST /token HTTP/1.1
    Host: oauth2.googleapis.com
    Content-Type: application/x-www-form-urlencoded
    response_type=code&
    scope=openid%20profile%20email // 增加openid
    client_id=your_client_id&
    client_secret=your_client_secret_only_known_by_server&
    redirect_uri=https%3A//oauth2.example.com/code

响应

    HTTP/1.1 200 OK
    Content-Type: application/json
    Cache-Control: no-store
    Pragma: no-cache

    {
    "access_token": "dasdqwdqd",
    "token_type": "Bearer",
    "refresh_token": "casdqwfw",
    "expires_in": 3600,
    "id_token": "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
      xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" // id令牌是jwt结构的编码令牌，可以解码出如邮箱、用户标识、令牌有效时间等信息
    }

### 源码目录

```shell
/appauth4cj                  # 项目根目录
├── doc                      # 文档目录
│   ├── assets               # 文档资源目录
│   └── feature_api.md       # API接口文档
├── entry                    # 示例代码文件夹
├── appauth                  # appauth库文件夹
│    └─ src/main/cangjie     # 核心代码                  
├── README.md                # 安装使用方法      
```

### 接口说明

主要类和函数接口说明详见 [API](./doc/feature_api.md)

### 编译构建

1.module方式引入

1. 克隆下载项目
2. 将 appauth 模块拷贝到应用项目下
3. 修改自身应用 entry 下的 oh-package.json5 文件，在 dependencies 字段添加 "appauth": "file:../appauth"
```shell
{
  "name": "entry",
  "version": "1.0.0",
  "description": "Please describe the basic information.",
  "main": "",
  "author": "",
  "license": "",
  "dependencies": {
    "appauth": "file:../appauth"
  }
}
```
4. 同步应用 entry/ 下的 cjpm.toml 文件，会自动添加依赖，如果没有可以手动在 [dependencies] 字段下添加 appauth = {path = "../../../../appauth", version = "1.0.0"}，这里需要配置自己机器上的stdx，具体配置步骤见stdx说明。
```shell
[dependencies]
appauth = {path = "../../../../appauth", version = "1.0.0"}
```
5. 在项目中引用
```cangjie
  import appauth.*
```

2.三方库方式引入
1. 目标工程把 appauth4cj 依赖库作为 git submodule 引入
```
> cd $工程根目录
> mkdir third-party
> cd third-party
> git submodule add "https://gitcode.com/Cangjie-TPC/appauth4cj.git"
```
2. 修改自身应用 entry/ 下的 cjpm.toml 文件，添加依赖
```
[dependencies]
appauth = {path = "../../../../third-party/appauth4cj/appauth", version = "1.0.0"}
```
3. 在项目中引用
```cangjie
import appauth.*
```

## 使用说明

## 接口说明

### 功能示例

## 约束与限制
在下述版本验证通过：

    DevEco Studio 5.1.1 Release (5.1.1.823)
    Cangjie Support Plugin 5.1.1.823
    Cangjie Compiler: 1.0.1 (cjnative)

## 开源协议
本项目基于 [Apache License 2.0](./LICENSE)，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。
