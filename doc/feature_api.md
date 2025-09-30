# appauth4cj库

## 介绍

appauth4cj专注于实现OAuth 2.0和OpenID Connect协议, 为移动应用、桌面应用及Web应用提供安全、标准化的身份认证与授权解决方案。
1. 协议实现与标准化支持
2. 安全增强与最佳实践
3. 令牌管理与生命周期控制
4. 跨平台与多场景适配
5. 开发效率与灵活性优化

## appauth4cj

场景：授权代码,动态客户端注册,通过高级配置控制用于授权的浏览器

### 1. AuthorizationRequest

#### 1.1 主要接口

``` AuthorizationRequest
public class AuthorizationRequest <: AuthorizationManagementRequest{
    /*
    * 获取作用域
    *
    * 返回值 - Set<String>
    */
    public func getScopeSet(): Set<String>

    /*
    * 获取提示值
    *
    * 返回值 - Set<String>
    */
    public func getPromptValues(): Set<String>

    /*
    * 获取ui设置值
    *
    * 返回值 - Set<String>
    */
    public func getUiLocales(): Set<String>

    /*
    * 获取状态
    *
    * 返回值 - String
    */
    public func getState(): String

    /*
    * 获取语言环境
    *
    * 返回值 - Set<String>
    */
    public func getClaimsLocales(): Set<String>
    
    /*
    * 为持久存储或本地传输生成授权请求JSON
    *
    * 返回值 - JsonObject
    */
    public override func jsonSerialize(): JsonObject
    
    /*
    * 为持久存储或本地传输生成授权请求JSON,将json转换成字符串
    *
    * 返回值 - String
    */
    public override func jsonSerializeString(): String
    
    /*
    * 从JSON字符串中读取授权请求,如果提供的JSON与预期结构不匹配,则报错
    *
    * 参数 - json 包含授权请求的json对象
    *
    * 返回值 - AuthorizationRequest
    */
    public static func jsonDeserialize(json: JsonObject): AuthorizationRequest
    
    /*
    * JSON字符串转换为JSON对象形式,在执行jsonDeserialize(json: JsonObject)方法
    *
    * 参数 - jsonStr 包含授权请求的json字符串
    *
    * 返回值 - AuthorizationRequest
    */
    public static func jsonDeserialize(jsonStr: String): AuthorizationRequest
}

public class AuthorizationRequest_Builder {
    /*
    * 创建授权请求生成器
    *
    * 参数 - configuration 配置项
    * 参数 - clientId 客户端ID
    * 参数 - responseType 响应类型
    * 参数 - redirectUri 重定向Uri
    */
    public init(
        configuration: AuthorizationServiceConfiguration,
        clientId: String,
        responseType: String,
        redirectUri: Uri
    )
    
    /*
    * 设置授权请求生成器配置
    *
    * 参数 - configuration 授权请求生成器配置
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setAuthorizationServiceConfiguration(configuration: AuthorizationServiceConfiguration): AuthorizationRequest_Builder
    
    /*
    * 设置授权请求生成器客户端ID
    *
    * 参数 - clientId 客户端ID
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setClientId(clientId: String): AuthorizationRequest_Builder
    
    /*
    * 设置显示
    *
    * 参数 - display 显示
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setDisplay(display: String): AuthorizationRequest_Builder
    
    /*
    * 设置登录提示
    *
    * 参数 - loginHint 登录提示
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setLoginHint(loginHint: String): AuthorizationRequest_Builder
    
    /*
    * 设置提示
    *
    * 参数 - prompt 提示
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setPrompt(prompt: String): AuthorizationRequest_Builder
    
    /*
    * 设置提示值
    *
    * 参数 - promptValues 提示值
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setPromptValues(promptValues: String): AuthorizationRequest_Builder
    
    /*
    * 设置Ui本地语言
    *
    * 参数 - uiLocales Ui本地语言
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setUiLocales(uiLocales: String): AuthorizationRequest_Builder
    
    /*
    * 设置Ui本地语言值
    *
    * 参数 - promptValues Ui本地语言值集合
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setUiLocalesValues(promptValues: Array<String>): AuthorizationRequest_Builder
    
    /*
    * 设置响应类型
    *
    * 参数 - responseType 响应类型
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setResponseType(responseType: String): AuthorizationRequest_Builder
    
    /*
    * 设置重定向Uri
    *
    * 参数 - redirectUri 重定向Uri
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setRedirectUri(redirectUri: Uri): AuthorizationRequest_Builder
    
    /*
    * 设置范围
    *
    * 参数 - scope 范围
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setScope(scope: String): AuthorizationRequest_Builder
    
    /*
    * 设置范围值集合
    *
    * 参数 - scopes 范围值集合
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setScopes(scopes: Array<String>): AuthorizationRequest_Builder
    
    /*
    * 设置状态
    *
    * 参数 - state 状态
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setState(state: String): AuthorizationRequest_Builder
    
    /*
    * 设置一次性令牌
    *
    * 参数 - nonce 一次性令牌
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setNonce(nonce: String): AuthorizationRequest_Builder
    
    /*
    * 设置代码验证器
    *
    * 参数 - codeVerifier 代码验证器
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setCodeVerifier(codeVerifier: String): AuthorizationRequest_Builder
    
    /*
    * 设置代码验证器
    *
    * 参数 - codeVerifier 代码验证器
    * 参数 - codeVerifierChallenge 代码验证器验证
    * 参数 - codeVerifierChallengeMethod 代码验证器验证方法
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setCodeVerifier(codeVerifier: String, codeVerifierChallenge: String, codeVerifierChallengeMethod: String): AuthorizationRequest_Builder
    
    /*
    * 设置响应模式
    *
    * 参数 - responseMode 响应模式
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setResponseMode(responseMode: String): AuthorizationRequest_Builder
    
    /*
    * 设置claims
    *
    * 参数 - claims JSON对象
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setClaims(claims: JsonObject): AuthorizationRequest_Builder
    
    /*
    * 设置本地claims
    *
    * 参数 - claims 本地claims集合
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setClaimsLocales(claimsLocalesValues: Array<String>): AuthorizationRequest_Builder
    
    /*
    * 设置其他参数
    *
    * 参数 - additionalParameters 其他参数
    *
    * 返回值 - AuthorizationRequest_Builder
    */
    public func setAdditionalParameters(additionalParameters: HashMap<String, String>): AuthorizationRequest_Builder
    
    /*
    * 返回 授权请求器
    *
    * 返回值 - AuthorizationRequest
    */
    public func build(): AuthorizationRequest
}
```

### 2. AuthorizationResponse

#### 2.1 主要接口

```AuthorizationResponse
public class AuthorizationResponse <: AuthorizationManagementResponse {
    /*
    * 获取范围
    *
    * 返回值 - Set<String>
    */
    public func getScopeSet(): Set<String>
    
    /*
    * 创建令牌交换请求
    *
    * 返回值 - TokenRequest
    */
    public func createTokenExchangeRequest(): TokenRequest
    
    /*
    * 创建令牌交换请求
    *
    * 参数 - additionalExchangeParameters 其他交换参数
    *
    * 返回值 - TokenRequest
    */
    public func createTokenExchangeRequest(additionalExchangeParameters: Map<String, String>): TokenRequest
    
    /*
    * 获取状态
    *
    * 返回值 - String
    */
    public override func getState(): String
        
    /*
    * 返回为持久存储或本地传输授权请求的JSON字符串
    *
    * 返回值 - String
    */
    public override func jsonSerializeString(): String
        
    /*
    * 返回为持久存储或本地传输授权请求的JSON
    *
    * 返回值 - JsonObject
    */
    public override func jsonSerialize(): JsonObject
            
    /*
    * 从由生成的JSON中读取授权响应
    *
    * 参数 - json 授权响应的JSON对象
    *
    * 返回值 - AuthorizationResponse
    */
    public static func jsonDeserialize(json: JsonObject): AuthorizationResponse
            
    /*
    * 从由生成的JSON字符串中读取授权响应
    *
    * 参数 - jsonStr 授权响应的JSON字符串
    *
    * 返回值 - AuthorizationResponse
    */
    public static func jsonDeserialize(jsonStr: String): AuthorizationResponse
}

public class AuthorizationResponse_Builder {
    /*
    * 授权响应生成器初始化器
    *
    * 参数 - request 授权响应
    */
    public init(request: AuthorizationRequest)
    
    /*
    * 从uri中读取数据生成授权响应
    *
    * 参数 - uri uri
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func fromUri(uri: Uri): AuthorizationResponse_Builder
    
    /*
    * 设置状态
    *
    * 参数 - state 状态
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setState(state: String): AuthorizationResponse_Builder
    
    /*
    * 设置令牌类型
    *
    * 参数 - tokenType 令牌类型
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setTokenType(tokenType: String): AuthorizationResponse_Builder
    
    /*
    * 设置授权码
    *
    * 参数 - authorizationCode 授权码
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setAuthorizationCode(authorizationCode: String): AuthorizationResponse_Builder
    
    /*
    * 设置访问令牌
    *
    * 参数 - accessToken 访问令牌
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setAccessToken(accessToken: String): AuthorizationResponse_Builder
    
    /*
    * 设置访问令牌有效期
    *
    * 参数 - expirationTime 访问令牌有效期
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setAccessTokenExpiresIn(expirationTime: Int64): AuthorizationResponse_Builder
    
    /*
    * 设置访问令牌过期时间
    *
    * 参数 - expirationTime 访问令牌过期时间
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setAccessTokenExpirationTime(expirationTime: Int64): AuthorizationResponse_Builder
    
    /*
    * 设置Id令牌
    *
    * 参数 - idToken Id令牌
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setIdToken(idToken: String): AuthorizationResponse_Builder
    
    /*
    * 设置范围
    *
    * 参数 - scope 范围值
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setScope(scope: String): AuthorizationResponse_Builder
    
    /*
    * 设置范围集合
    *
    * 参数 - scopes 范围值集合
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setScopes(scopes: Array<String>): AuthorizationResponse_Builder
    
    /*
    * 设置其他参数
    *
    * 参数 - additionalParameters 其他参数
    *
    * 返回值 - AuthorizationResponse_Builder
    */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): AuthorizationResponse_Builder
    
    /*
    * AuthorizationResponse构造器
    *
    */
    public func build()
}
```

### 3. AuthorizationException

#### 3.1 主要接口

```AuthorizationException
public class AuthorizationException {
    /*
    * 返回根据提供的错误字符串匹配异常类型
    *
    * 参数 - error 错误字符串
    *
    * 返回值 - AuthorizationException
    */
    public static func byStringAuthorizationRequestErrors(error: String): AuthorizationException
    
    /*
    * 返回根据提供的错误字符串匹配异常类型
    *
    * 参数 - error 错误字符串
    *
    * 返回值 - AuthorizationException
    */
    public static func byStringTokenRequestErrors(error: String): AuthorizationException

    
    /*
    * 返回根据提供的错误字符串匹配异常类型
    *
    * 参数 - error 错误字符串
    *
    * 返回值 - AuthorizationException
    */
    public static func byStringRegistrationRequestErrors(error: String): AuthorizationException

    /*
    * 根据已有AuthorizationRequestErrors和TokenRequestErrors错误加上一部分信息创建新Exception
    *
    * 参数 - ex 错误字符串
    * 参数 - errorOverride 错误字符串
    * 参数 - errorDescriptionOverride 错误字符串
    * 参数 - errorUriOverride 错误字符串
    *
    * 返回值 - AuthorizationException
    */
    public static func fromOAuthTemplate(ex: AuthorizationException, errorOverride: String, errorDescriptionOverride: String, errorUriOverride: Uri): AuthorizationException
    
    /*
    * 根据json字符串创建新的JsonException
    *
    * 参数 - json json字符串
    *
    * 返回值 - JsonException
    */
    public static func fromJson(json: String): JsonException
    
    /*
    * 根据json数据创建新的JsonException
    *
    * 参数 - json json对象
    *
    * 返回值 - JsonException
    */
    public static func fromJson(json: JsonObject): JsonException
    
    
    /*
    * 从Intent获取数据创建AuthorizationException
    *
    * 参数 - data Intent数据
    *
    * 返回值 - AuthorizationException
    */
    public static func fromIntent(data: Intent): AuthorizationException
        
    /*
    * tojson返回的值转化成字符串
    *
    * 返回值 - String
    */
    public func toJsonString(): String
    
    /*
    * 返回json对象
    *
    * 返回值 - JsonObject
    */
    public func toJson(): JsonObject
    
    /*
    * 将toJson生成的数据转换成Intent
    *
    * 返回值 - JsonObject
    */
    public func toIntent(): Intent
    
    /*
    * 返回map映射的exception
    *
    * 参数 - exceptions exception的集合
    *
    * 返回值 - Map<String, AuthorizationException>
    */
    public static func exceptionMapByString(exceptions: ArrayList<AuthorizationException>): Map<String, AuthorizationException>
    
    /*
    * 错误相等方法
    *
    * 参数 - obj 错误对象
    *
    * 返回值 - Bool
    */
    public func equals(obj: Object): Bool    
    
    /*
    * 返回hashCode值
    *
    * 返回值 - Int32
    */
    public func hashCode(): Int32
    
    /*
    * 返回toJsonString()方法修改后的字符串
    *
    * 返回值 - String
    */
    public func toString(): String
    
}
```

### 4. AppAuthConfiguration

#### 4.1 AppAuthConfiguration

```AppAuthConfiguration
public class AppAuthConfiguration {
    /*
    * 创建AppAuthConfiguration
    * 
    * 参数 - browserMatcher
    * 参数 - connectionBuilder
    * 参数 - skipIssuerHttpsCheck
    * 
    * 返回值 - AppAuthConfiguration
    */
    public static func build(browserMatcher!: String, connectionBuilder!: ConnectionBuilder, skipIssuerHttpsCheck!: Bool): AppAuthConfiguration

    /*
    * 获取mBrowserMatcher
    * 
    * 返回值 - Unit
    */
    public func getBrowserMatcher()
    
    /*
    * 获取mConnectionBuilder
    * 
    * 返回值 - ConnectionBuilder
    */
    public func getConnectionBuilder(): ConnectionBuilder
    
    /*
    * 获取mSkipIssuerHttpsCheck
    * 
    * 返回值 - Bool
    */
    public func getSkipIssuerHttpsCheck(): Bool
}

```

### 5. 令牌请求与响应

#### 5.1 TokenRequest

```TokenRequest
public class TokenRequest {

    /*
    * 初始化令牌请求
    * 
    * 参数:
    *   configuration - AuthorizationServiceConfiguration 授权服务配置
    *   nonce - String 随机数
    *   clientId - String 客户端ID
    *   grantType - String 授权类型
    *   redirectUri - Option<Uri> 重定向URI
    *   authorizationCode - String 授权码
    *   scope - String 作用域
    *   refreshToken - String 刷新令牌
    *   codeVerifier - String 代码验证器
    *   additionalParameters - Map<String, String> 附加参数
    */
    init(configuration: AuthorizationServiceConfiguration, nonce: String, clientId: String, grantType: String, redirectUri: Option<Uri>, authorizationCode: String, scope: String, refreshToken: String, codeVerifier: String, additionalParameters: Map<String, String>)
    
    ## Methods
    
    /*
    * 获取作用域集合
    * 
    * 返回值: Set<String> 作用域集合
    */
    getScopeSet(): Set<String>
    
    /*
    * 获取请求参数
    * 
    * 返回值: Map<String, String> 请求参数
    */
    getRequestParameters(): Map<String, String>
    
    /*
    * JSON序列化
    * 
    * 返回值: JsonObject JSON对象
    */
    jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * 返回值: String JSON字符串
    */
    jsonSerializeString(): String
    
    /*
    * 从JSON反序列化
    * 
    * 参数:
    *   json - JsonObject JSON对象
    * 
    * 返回值: TokenRequest 令牌请求
    */
    jsonDeserialize(json: JsonObject): TokenRequest
    
    /*
    * 从JSON反序列化
    * 
    * 参数:
    *   json - String JSON字符串
    * 
    * 返回值: TokenRequest 令牌请求
    */
    jsonDeserialize(json: String): TokenRequest
}
```
#### 5.2 TokenResponse

```TokenResponse
public class TokenResponse {
    
    /*
    * 初始化令牌响应
    * 
    * 参数:
    *   request - TokenRequest 令牌请求
    *   tokenType - String 令牌类型
    *   accessToken - String 访问令牌
    *   accessTokenExpirationTime - Int64 访问令牌过期时间
    *   idToken - String ID令牌
    *   refreshToken - String 刷新令牌
    *   scope - String 作用域
    *   additionalParameters - Map<String, String> 附加参数
    */
    init(request: TokenRequest, tokenType: String, accessToken: String, accessTokenExpirationTime: Int64, idToken: String, refreshToken: String, scope: String, additionalParameters: Map<String, String>)
    
    ## Methods
    
    /*
    * 获取作用域集合
    * 
    * 返回值: Set<String> 作用域集合
    */
    getScopeSet(): Set<String>
    
    /*
    * JSON序列化
    * 
    * 返回值: JsonObject JSON对象
    */
    jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * 返回值: String JSON字符串
    */
    jsonSerializeString(): String
    
    /*
    * 从JSON反序列化
    * 
    * 参数:
    *   json - JsonObject JSON对象
    * 
    * 返回值: TokenResponse 令牌响应
    */
    jsonDeserialize(json: JsonObject): TokenResponse
    
    /*
    * 从JSON字符串反序列化
    * 
    * 参数:
    *   jsonStr - String JSON字符串
    * 
    * 返回值: TokenResponse 令牌响应
    */
    jsonDeserialize(jsonStr: String): TokenResponse
}

```

### 6. 认证服务

#### 6.1 AuthState

```AuthState
public class AuthState {
    
    /*
    * 使用配置初始化
    * 
    * 参数:
    *   config - AuthorizationServiceConfiguration 授权服务配置
    */
    init(config: AuthorizationServiceConfiguration)
    
    /*
    * 使用授权响应或错误初始化
    * 
    * 参数:
    *   authResponse - AuthorizationResponse? 授权响应
    *   authError - AuthorizationException? 授权错误
    */
    init(authResponse: ?AuthorizationResponse, authError: ?AuthorizationException)
    
    /*
    * 使用注册响应初始化
    * 
    * 参数:
    *   regResponse - RegistrationResponse? 注册响应
    */
    init(regResponse: ?RegistrationResponse)
    
    /*
    * 使用授权响应、令牌响应或授权异常初始化
    * 
    * 参数:
    *   authResponse - AuthorizationResponse? 授权响应
    *   tokenResponse - TokenResponse? 令牌响应
    *   authException - AuthorizationException? 授权异常
    */
    init(authResponse: ?AuthorizationResponse, tokenResponse: ?TokenResponse, authException: ?AuthorizationException)
    
    ## Methods
    
    /*
    * 获取刷新令牌
    * 
    * 返回值: String 刷新令牌
    */
    getRefreshToken(): String
    
    /*
    * 获取作用域
    * 
    * 返回值: String 作用域
    */
    getScope(): String
    
    /*
    * 获取作用域集合
    * 
    * 返回值: Set<String> 作用域集合
    */
    getScopeSet(): Set<String>
    
    /*
    * 获取最后的授权响应
    * 
    * 返回值: Option<AuthorizationResponse> 最后的授权响应
    */
    getLastAuthorizationResponse(): Option<AuthorizationResponse>
    
    /*
    * 获取最后的令牌响应
    * 
    * 返回值: Option<TokenResponse> 最后的令牌响应
    */
    getLastTokenResponse(): Option<TokenResponse>
    
    /*
    * 获取最后的注册响应
    * 
    * 返回值: Option<RegistrationResponse> 最后的注册响应
    */
    getLastRegistrationResponse(): Option<RegistrationResponse>
    
    /*
    * 获取授权服务配置
    * 
    * 返回值: AuthorizationServiceConfiguration 授权服务配置
    */
    getAuthorizationServiceConfiguration(): AuthorizationServiceConfiguration
    
    /*
    * 获取访问令牌
    * 
    * 返回值: String 访问令牌
    */
    getAccessToken(): String
    
    /*
    * 获取访问令牌过期时间
    * 
    * 返回值: Int64 访问令牌过期时间
    */
    getAccessTokenExpirationTime(): Int64
    
    /*
    * 获取ID令牌
    * 
    * 返回值: String ID令牌
    */
    getIdToken(): String
    
    /*
    * 获取解析后的ID令牌
    * 
    * 返回值: Option<IdToken> 解析后的ID令牌
    */
    getParsedIdToken(): Option<IdToken>
    
    /*
    * 获取客户端密钥
    * 
    * 返回值: String 客户端密钥
    */
    getClientSecret(): String
    
    /*
    * 获取客户端密钥过期时间
    * 
    * 返回值: Int64 客户端密钥过期时间
    */
    getClientSecretExpirationTime(): Int64
    
    /*
    * 检查是否已授权
    * 
    * 返回值: Bool 是否已授权
    */
    isAuthorized(): Bool
    
    /*
    * 获取授权异常
    * 
    * 返回值: Option<AuthorizationException> 授权异常
    */
    getAuthorizationException(): Option<AuthorizationException>
    
    /*
    * 检查是否需要刷新令牌
    * 
    * 返回值: Bool 是否需要刷新令牌
    */
    getNeedsTokenRefresh(): Bool
    
    /*
    * 设置是否需要刷新令牌
    * 
    * 参数:
    *   needsTokenRefresh - Bool 是否需要刷新令牌
    */
    setNeedsTokenRefresh(needsTokenRefresh: Bool): Unit
    
    /*
    * 检查客户端密钥是否已过期
    * 
    * 返回值: Bool 客户端密钥是否已过期
    */
    hasClientSecretExpired(): Bool
    
    /*
    * 更新授权响应或错误
    * 
    * 参数:
    *   authResponse - AuthorizationResponse? 授权响应
    *   authError - AuthorizationException? 授权错误
    */
    update(authResponse: ?AuthorizationResponse, authError: ?AuthorizationException): Unit
    
    /*
    * 更新令牌响应或错误
    * 
    * 参数:
    *   tokenResponse - TokenResponse? 令牌响应
    *   authError - AuthorizationException? 授权错误
    */
    update(tokenResponse: ?TokenResponse, authError: ?AuthorizationException): Unit
    
    /*
    * 更新注册响应
    * 
    * 参数:
    *   regResponse - RegistrationResponse? 注册响应
    */
    update(regResponse: ?RegistrationResponse): Unit
    
    /*
    * 使用新令牌执行操作
    * 
    * 参数:
    *   service - AuthorizationService? 授权服务
    *   action - AuthStateAction? 授权状态操作
    */
    performActionWithFreshTokens(service: ?AuthorizationService, action: ?AuthStateAction): Unit
    
    /*
    * 使用新令牌执行操作
    * 
    * 参数:
    *   service - AuthorizationService? 授权服务
    *   clientAuth - ClientAuthentication? 客户端认证
    *   action - AuthStateAction? 授权状态操作
    */
    performActionWithFreshTokens(service: ?AuthorizationService, clientAuth: ?ClientAuthentication, action: ?AuthStateAction): Unit
    
    /*
    * 使用新令牌执行操作
    * 
    * 参数:
    *   service - AuthorizationService? 授权服务
    *   refreshTokenAdditionalParams - Map<String, String> 刷新令牌附加参数
    *   action - AuthStateAction? 授权状态操作
    */
    performActionWithFreshTokens(service: ?AuthorizationService, refreshTokenAdditionalParams: Map<String, String>, action: ?AuthStateAction): Unit
    
    /*
    * 使用新令牌执行操作
    * 
    * 参数:
    *   service - AuthorizationService? 授权服务
    *   clientAuth - ClientAuthentication? 客户端认证
    *   refreshTokenAdditionalParams - Map<String, String> 刷新令牌附加参数
    *   action - AuthStateAction? 授权状态操作
    */
    performActionWithFreshTokens(service: ?AuthorizationService, clientAuth: ?ClientAuthentication, refreshTokenAdditionalParams: Map<String, String>, action: ?AuthStateAction): Unit
    
    /*
    * 创建令牌刷新请求
    * 
    * 返回值: TokenRequest 令牌刷新请求
    */
    createTokenRefreshRequest(): TokenRequest
    
    /*
    * 创建令牌刷新请求
    * 
    * 参数:
    *   additionalParameters - Map<String, String> 附加参数
    * 
    * 返回值: TokenRequest 令牌刷新请求
    */
    createTokenRefreshRequest(additionalParameters: Map<String, String>): TokenRequest
    
    /*
    * JSON序列化
    * 
    * 返回值: JsonObject JSON对象
    */
    jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * 返回值: String JSON字符串
    */
    jsonSerializeString(): String
    
    /*
    * 从JSON反序列化
    * 
    * 参数:
    *   json - JsonObject JSON对象
    * 
    * 返回值: AuthState 授权状态
    */
    jsonDeserialize(json: JsonObject): AuthState
    
    /*
    * 从JSON字符串反序列化
    * 
    * 参数:
    *   jsonStr - String JSON字符串
    * 
    * 返回值: AuthState 授权状态
    */
    jsonDeserialize(jsonStr: String): AuthState
    
    /*
    * 获取客户端认证
    * 
    * 返回值: ClientAuthentication 客户端认证
    */
    getClientAuthentication(): ClientAuthentication

}

```

### 7. 注册请求与响应

#### 7.1 ConnectionBuilder

```
public interface ConnectionBuilder {

    func openConnection(): Unit
}
```

#### 7.2 DefaultConnectionBuilder

```
public class DefaultConnectionBuilder <: ConnectionBuilder {

}
```
#### 7.3 RegistrationRequest

```RegistrationRequest
public class RegistrationRequest {

    /*
    * 初始化注册请求
    * 
    * 参数:
    *   configuration - AuthorizationServiceConfiguration 授权服务配置
    *   redirectUris - ArrayList<Uri> 重定向URI列表
    *   responseTypes - ArrayList<String> 响应类型列表
    *   grantTypes - ArrayList<String> 授权类型列表
    *   subjectType - String 主题类型
    *   jwksUri - Option<Uri> JWKS URI
    *   jwks - JsonObject JWKS对象
    *   tokenEndpointAuthenticationMethod - String 令牌端点认证方法
    *   additionalParameters - Map<String, String> 附加参数
    */
    init(configuration: AuthorizationServiceConfiguration, redirectUris: ArrayList<Uri>, responseTypes: ArrayList<String>, grantTypes: ArrayList<String>, subjectType: String, jwksUri: Option<Uri>, jwks: JsonObject, tokenEndpointAuthenticationMethod: String, additionalParameters: Map<String, String>)
    
    ## Methods
    
    /*
    * 转换为JSON字符串
    * 
    * 返回值: String JSON字符串
    */
    toJsonString(): String
    
    /*
    * JSON序列化
    * 
    * 返回值: JsonObject JSON对象
    */
    jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * 返回值: String JSON字符串
    */
    jsonSerializeString(): String
    
    /*
    * JSON序列化参数
    * 
    * 返回值: JsonObject JSON对象
    */
    jsonSerializeParams(): JsonObject
    
    /*
    * 从JSON反序列化
    * 
    * 参数:
    *   json - JsonObject JSON对象
    */
    jsonDeserialize(json: JsonObject)
    
    /*
    * 从JSON字符串反序列化
    * 
    * 参数:
    *   jsonStr - String JSON字符串
    */
    jsonDeserialize(jsonStr: String)

}
```
#### 7.4 RegistrationResponse

```RegistrationResponse
public class RegistrationResponse {
    
    /*
    * 初始化注册响应
    * 
    * 参数:
    *   request - RegistrationRequest 注册请求
    *   clientId - String 客户端ID
    *   clientIdIssuedAt - Int64 客户端ID签发时间
    *   clientSecret - String 客户端密钥
    *   clientSecretExpiresAt - Int64 客户端密钥过期时间
    *   registrationAccessToken - String 注册访问令牌
    *   registrationClientUri - Option<Uri> 注册客户端URI
    *   tokenEndpointAuthMethod - String 令牌端点认证方法
    *   additionalParameters - Map<String, String> 附加参数
    */
    init(request: RegistrationRequest, clientId: String, clientIdIssuedAt: Int64, clientSecret: String, clientSecretExpiresAt: Int64, registrationAccessToken: String, registrationClientUri: Option<Uri>, tokenEndpointAuthMethod: String, additionalParameters: Map<String, String>)
    
    ## Methods
    
    /*
    * 从JSON反序列化
    * 
    * 参数:
    *   request - RegistrationRequest 注册请求
    *   jsonStr - String JSON字符串
    * 
    * 返回值: RegistrationResponse 注册响应
    */
    fromJson(request: RegistrationRequest, jsonStr: String): RegistrationResponse
    
    /*
    * 从JSON反序列化
    * 
    * 参数:
    *   request - RegistrationRequest 注册请求
    *   json - JsonObject JSON对象
    * 
    * 返回值: RegistrationResponse 注册响应
    */
    fromJson(request: RegistrationRequest, json: JsonObject): RegistrationResponse
    
    /*
    * JSON序列化
    * 
    * 返回值: JsonObject JSON对象
    */
    jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * 返回值: String JSON字符串
    */
    jsonSerializeString(): String
    
    /*
    * 从JSON反序列化
    * 
    * 参数:
    *   json - JsonObject JSON对象
    * 
    * 返回值: RegistrationResponse 注册响应
    */
    jsonDeserialize(json: JsonObject): RegistrationResponse
    
    /*
    * 从JSON字符串反序列化
    * 
    * 参数:
    *   jsonStr - String JSON字符串
    * 
    * 返回值: RegistrationResponse 注册响应
    */
    jsonDeserialize(jsonStr: String): RegistrationResponse
    
    /*
    * 检查客户端密钥是否已过期
    * 
    * 返回值: Bool 客户端密钥是否已过期
    */
    hasClientSecretExpired(): Bool

}
```

### 8. 认证接口实现和IDToken处理

#### 8.1 ClientAuthentication

```ClientAuthentication
public interface ClientAuthentication {
    /*
    * 获取请求头
    * 
    * 参数:
    *   clientId - String 客户端ID
    * 
    * 返回值: Map<String, String> 请求头
    */
    getRequestHeaders(clientId: String): Map<String, String>
    
    /*
    * 获取请求参数
    * 
    * 参数:
    *   clientId - String 客户端ID
    * 
    * 返回值: Map<String, String> 请求参数
    */
    getRequestParameters(clientId: String): Map<String, String>

}
```

#### 8.2 ClientSecretBasic

```
public class ClientSecretBasic <: ClientAuthentication {
    /*
    * 使用客户端密钥初始化
    * 
    * 参数:
    *   clientSecret - String 客户端密钥
    */
    init(clientSecret: String)
    
    ## Methods
    
    /*
    * 获取请求参数
    * 
    * 参数:
    *   clientId - String 客户端ID
    * 
    * 返回值: Map<String, String> 请求参数
    */
    getRequestParameters(clientId: String): Map<String, String>
    
    /*
    * 获取请求头
    * 
    * 参数:
    *   clientId - String 客户端ID
    * 
    * 返回值: Map<String, String> 请求头
    */
    getRequestHeaders(clientId: String): Map<String, String>
}
```
#### 8.3 ClientSecretPost

```ClientSecretPost
public class ClientSecretPost <: ClientAuthentication {
    /*
    * 使用客户端密钥初始化
    * 
    * 参数:
    *   clientSecret - String 客户端密钥
    */
    init(clientSecret: String)
    
    ## Methods
    
    /*
    * 获取请求参数
    * 
    * 参数:
    *   clientId - String 客户端ID
    * 
    * 返回值: Map<String, String> 请求参数
    */
    getRequestParameters(clientId: String): Map<String, String>
    
    /*
    * 获取请求头
    * 
    * 参数:
    *   clientId - String 客户端ID
    * 
    * 返回值: Map<String, String> 请求头
    */
    getRequestHeaders(clientId: String): Map<String, String>

}
```
#### 8.4 NoClientAuthentication

```NoClientAuthentication
public class NoClientAuthentication <: ClientAuthentication {

    /*
    * 获取请求头
    * 
    * 参数:
    *   clientId - String 客户端ID
    * 
    * 返回值: Map<String, String> 请求头
    */
    getRequestHeaders(clientId: String): Map<String, String>
    
    /*
    * 获取请求参数
    * 
    * 参数:
    *   clientId - String 客户端ID
    * 
    * 返回值: Map<String, String> 请求参数
    */
    getRequestParameters(clientId: String): Map<String, String>


}
```

### 9. 会话结束请求与响应

#### 9.1 EndSessionRequest

```EndSessionRequest
public class EndSessionRequest <: AuthorizationManagementRequest {
    /*
    * 创建结束会话请求
    *
    * 参数 - configuration 授权服务配置
    * 参数 - idTokenHint ID令牌提示
    * 参数 - postLogoutRedirectUri 登出后重定向Uri
    * 参数 - state 状态
    * 参数 - uiLocales UI语言环境
    * 参数 - additionalParameters 附加参数
    */
    public init(configuration: AuthorizationServiceConfiguration, idTokenHint: String, postLogoutRedirectUri: ?AuthUri, state: String, uiLocales: String, additionalParameters: Map<String, String>)
    
    
    /*
    * 获取状态值
    *
    * 返回值 - String
    */
    public override func getState(): String
    
    /*
    * 获取登出后的重定向Uri
    *
    * 返回值 - ?AuthUri
    */
    public func gePostLogoutRedirectUri(): ?AuthUri
    
    /*
    * 获取ID Token提示
    *
    * 返回值 - ?String
    */
    public func getIdTokenHint(): ?String
    
    /*
    * 获取UI语言环境集合
    *
    * 返回值 - Set<String>
    */
    public func getUiLocales(): Set<String>
    
    /*
    * 获取额外参数
    *
    * 返回值 - Map<String, String>
    */
    public func geAdditionalParameters(): Map<String, String>
    
    /*
    * 构建结束会话请求的Uri
    *
    * 返回值 - AuthUri
    */
    public func toUri(): AuthUri
    
    /*
    * 序列化为JSON对象
    *
    * 返回值 - JsonObject
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * 序列化为JSON字符串
    *
    * 返回值 - String
    */
    public func jsonSerializeString(): String
    
    /*
    * 从JSON对象反序列化为EndSessionRequest对象
    *
    * 参数 - json JSON对象
    *
    * 返回值 - EndSessionRequest
    */
    public static func jsonDeserialize(json: JsonObject): EndSessionRequest
    
    /*
    * 从JSON字符串反序列化为EndSessionRequest对象
    *
    * 参数 - jsonStr JSON字符串
    *
    * 返回值 - EndSessionRequest
    */
    public static func jsonDeserialize(jsonStr: String): EndSessionRequest

}

public class EndSessionRequest_Builder {

    /*
    * 创建结束会话请求构建器
    *
    * 参数 - configuration 授权服务配置
    */
    public init(configuration: AuthorizationServiceConfiguration)
    
    /*
    * 设置ID Token提示
    *
    * 参数 - idTokenHint ID Token提示
    *
    * 返回值 - EndSessionRequest_Builder
    */
    public func setIdTokenHint(idTokenHint: String): EndSessionRequest_Builder
    
    /*
    * 设置登出后重定向Uri
    *
    * 参数 - postLogoutRedirectUri 登出后重定向Uri
    *
    * 返回值 - EndSessionRequest_Builder
    */
    public func setPostLogoutRedirectUri(postLogoutRedirectUri: AuthUri): EndSessionRequest_Builder
    
    /*
    * 设置状态
    *
    * 参数 - state 状态
    *
    * 返回值 - EndSessionRequest_Builder
    */
    public func setState(state: String): EndSessionRequest_Builder
    
    /*
    * 设置UI语言环境
    *
    * 参数 - uiLocales UI语言环境
    *
    * 返回值 - EndSessionRequest_Builder
    */
    public func setUiLocales(uiLocales: String): EndSessionRequest_Builder
    
    /*
    * 设置UI语言环境值集合
    *
    * 参数 - uiLocalesValues UI语言环境值集合
    *
    * 返回值 - EndSessionRequest_Builder
    */
    public func setUiLocalesValues(uiLocalesValues: Array<String>): EndSessionRequest_Builder
    
    /*
    * 设置额外参数
    *
    * 参数 - additionalParameters 额外参数
    *
    * 返回值 - EndSessionRequest_Builder
    */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): EndSessionRequest_Builder
    
    /*
    * 构建EndSessionRequest对象
    *
    * 返回值 - EndSessionRequest
    */
    public func build(): EndSessionRequest
}

```

#### 9.2 EndSessionResponse

```EndSessionResponse
public class EndSessionResponse <: AuthorizationManagementResponse {
    /*
    * 创建结束会话响应
    *
    * 参数 - request 结束会话请求
    * 参数 - state 状态
    */
    public init(request: EndSessionRequest, state: String)
    
    /*
    * 获取状态
    *
    * 返回值 - String
    */
    public func getState(): String
    
    /*
    * 序列化为JSON对象
    *
    * 返回值 - JsonObject
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * 从JSON对象反序列化为EndSessionResponse对象
    *
    * 参数 - json JSON对象
    *
    * 返回值 - EndSessionResponse
    */
    public static func jsonDeserialize(json: JsonObject): EndSessionResponse
    
    /*
    * 从JSON字符串反序列化为EndSessionResponse对象
    *
    * 参数 - jsonStr JSON字符串
    *
    * 返回值 - EndSessionResponse
    */
    public static func jsonDeserialize(jsonStr: String): EndSessionResponse
    
    }
    
    public class EndSessionResponse_Builder {
    
    /*
    * 创建结束会话响应构建器
    *
    * 参数 - request 结束会话请求
    */
    public init(request: EndSessionRequest)
    
    /*
    * 从Uri创建结束会话响应构建器
    *
    * 参数 - uri 授权Uri
    *
    * 返回值 - EndSessionResponse_Builder
    */
    public func fromUri(uri: AuthUri): EndSessionResponse_Builder
    
    /*
    * 设置状态
    *
    * 参数 - state 状态
    *
    * 返回值 - EndSessionResponse_Builder
    */
    public func setState(state: String): EndSessionResponse_Builder
    
    /*
    * 构建EndSessionResponse对象
    *
    * 返回值 - EndSessionResponse
    */
    public func build()
}
```
#### 9.3 AuthorizationServiceConfiguration

```AuthorizationServiceConfiguration
public class AuthorizationServiceConfiguration {
    
    /*
    * 使用授权端点和令牌端点初始化
    * 
    * 参数:
    *   authorizationEndpoint - AuthUri 授权端点
    *   tokenEndpoint - AuthUri 令牌端点
    */
    init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri)
    
    /*
    * 使用授权端点、令牌端点和注册端点初始化
    * 
    * 参数:
    *   authorizationEndpoint - AuthUri 授权端点
    *   tokenEndpoint - AuthUri 令牌端点
    *   registrationEndpoint - ?AuthUri 注册端点
    */
    init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri, registrationEndpoint: ?AuthUri)
    
    /*
    * 使用授权端点、令牌端点、注册端点和结束会话端点初始化
    * 
    * 参数:
    *   authorizationEndpoint - AuthUri 授权端点
    *   tokenEndpoint - AuthUri 令牌端点
    *   registrationEndpoint - ?AuthUri 注册端点
    *   endSessionEndpoint - ?AuthUri 结束会话端点
    */
    init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri, registrationEndpoint: ?AuthUri, endSessionEndpoint: ?AuthUri)
    
    /*
    * 使用发现文档初始化
    * 
    * 参数:
    *   discoveryDoc - AuthorizationServiceDiscovery 发现文档
    */
    init(discoveryDoc: AuthorizationServiceDiscovery)
    
    ## Methods
    
    /*
    * 转换为JSON
    * 
    * 返回值: JsonObject JSON对象
    */
    toJson(): JsonObject
    
    /*
    * 转换为JSON字符串
    * 
    * 返回值: String JSON字符串
    */
    toJsonString(): String
    
    /*
    * 从JSON反序列化
    * 
    * 参数:
    *   json - JsonObject JSON对象
    * 
    * 返回值: AuthorizationServiceConfiguration 授权服务配置
    */
    fromJson(json: JsonObject): AuthorizationServiceConfiguration
    
    /*
    * 从JSON字符串反序列化
    * 
    * 参数:
    *   jsonStr - String JSON字符串
    * 
    * 返回值: AuthorizationServiceConfiguration 授权服务配置
    */
    fromJson(jsonStr: String): AuthorizationServiceConfiguration
}
```
#### 9.4 AuthorizationServiceDiscovery

```AuthorizationServiceDiscovery
public class AuthorizationServiceDiscovery {

    /*
    * 通过发现文档初始化
    * 
    * 参数:
    *   discoveryDoc - JSONObject 发现文档
    * 
    * 异常:
    *   JSONException - JSON解析异常
    *   MissingArgumentException - 缺少必要字段异常
    */
    init(discoveryDoc: JsonObject)
    
    ## Methods
    
    /*
    * 获取发行方
    * 
    * 返回值: String 发行方
    */
    getIssuer(): String
    
    /*
    * 获取授权端点
    * 
    * 返回值: AuthUri 授权端点
    */
    getAuthorizationEndpoint(): AuthUri
    
    /*
    * 获取令牌端点
    * 
    * 返回值: AuthUri 令牌端点
    */
    getTokenEndpoint(): AuthUri
    
    /*
    * 获取结束会话端点
    * 
    * 返回值: AuthUri 结束会话端点
    */
    getEndSessionEndpoint(): AuthUri
    
    /*
    * 获取用户信息端点
    * 
    * 返回值: AuthUri 用户信息端点
    */
    getUserinfoEndpoint(): AuthUri
    
    /*
    * 获取JWKS URI
    * 
    * 返回值: AuthUri JWKS URI
    */
    getJwksUri(): AuthUri
    
    /*
    * 获取注册端点
    * 
    * 返回值: AuthUri 注册端点
    */
    getRegistrationEndpoint(): AuthUri
    
    /*
    * 获取支持的作用域
    * 
    * 返回值: Array<String> 支持的作用域
    */
    getScopesSupported(): Array<String>
    
    /*
    * 获取支持的响应类型
    * 
    * 返回值: Array<String> 支持的响应类型
    */
    getResponseTypesSupported(): Array<String>
    
    /*
    * 获取支持的响应模式
    * 
    * 返回值: Array<String> 支持的响应模式
    */
    getResponseModesSupported(): Array<String>
    
    /*
    * 获取支持的授权类型
    * 
    * 返回值: Array<String> 支持的授权类型
    */
    getGrantTypesSupported(): Array<String>
    
    /*
    * 获取支持的ACR值
    * 
    * 返回值: Array<String> 支持的ACR值
    */
    getAcrValuesSupported(): Array<String>
    
    /*
    * 获取支持的主题类型
    * 
    * 返回值: Array<String> 支持的主题类型
    */
    getSubjectTypesSupported(): Array<String>
    
    /*
    * 获取支持的ID令牌签名算法值
    * 
    * 返回值: Array<String> 支持的ID令牌签名算法值
    */
    getIdTokenSigningAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的ID令牌加密算法值
    * 
    * 返回值: Array<String> 支持的ID令牌加密算法值
    */
    getIdTokenEncryptionAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的ID令牌加密编码值
    * 
    * 返回值: Array<String> 支持的ID令牌加密编码值
    */
    getIdTokenEncryptionEncodingValuesSupported(): Array<String>
    
    /*
    * 获取支持的用户信息签名算法值
    * 
    * 返回值: Array<String> 支持的用户信息签名算法值
    */
    getUserinfoSigningAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的用户信息加密算法值
    * 
    * 返回值: Array<String> 支持的用户信息加密算法值
    */
    getUserinfoEncryptionAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的用户信息加密编码值
    * 
    * 返回值: Array<String> 支持的用户信息加密编码值
    */
    getUserinfoEncryptionEncodingValuesSupported(): Array<String>
    
    /*
    * 获取支持的请求对象签名算法值
    * 
    * 返回值: Array<String> 支持的请求对象签名算法值
    */
    getRequestObjectSigningAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的请求对象加密算法值
    * 
    * 返回值: Array<String> 支持的请求对象加密算法值
    */
    getRequestObjectEncryptionAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的请求对象加密编码值
    * 
    * 返回值: Array<String> 支持的请求对象加密编码值
    */
    getRequestObjectEncryptionEncodingValuesSupported(): Array<String>
    
    /*
    * 获取支持的令牌端点认证方法
    * 
    * 返回值: Array<String> 支持的令牌端点认证方法
    */
    getTokenEndpointAuthMethodsSupported(): Array<String>
    
    /*
    * 获取支持的令牌端点认证签名算法值
    * 
    * 返回值: Array<String> 支持的令牌端点认证签名算法值
    */
    getTokenEndpointAuthSigningAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的显示值
    * 
    * 返回值: Array<String> 支持的显示值
    */
    getDisplayValuesSupported(): Array<String>
    
    /*
    * 获取支持的声明类型
    * 
    * 返回值: Array<String> 支持的声明类型
    */
    getClaimTypesSupported(): Array<String>
    
    /*
    * 获取支持的声明
    * 
    * 返回值: Array<String> 支持的声明
    */
    getClaimsSupported(): Array<String>
    
    /*
    * 获取服务文档
    * 
    * 返回值: AuthUri 服务文档
    */
    getServiceDocumentation(): AuthUri
    
    /*
    * 获取支持的声明语言环境
    * 
    * 返回值: Array<String> 支持的声明语言环境
    */
    getClaimsLocalesSupported(): Array<String>
    
    /*
    * 获取支持的UI语言环境
    * 
    * 返回值: Array<String> 支持的UI语言环境
    */
    getUiLocalesSupported(): Array<String>
    
    /*
    * 检查是否支持声明参数
    * 
    * 返回值: Bool 是否支持声明参数
    */
    isClaimsParameterSupported(): Bool
    
    /*
    * 检查是否支持请求参数
    * 
    * 返回值: Bool 是否支持请求参数
    */
    isRequestParameterSupported(): Bool
    
    /*
    * 检查是否支持请求URI参数
    * 
    * 返回值: Bool 是否支持请求URI参数
    */
    isRequestUriParameterSupported(): Bool
    
    /*
    * 检查是否需要请求URI注册
    * 
    * 返回值: Bool 是否需要请求URI注册
    */
    requireRequestUriRegistration(): Bool
    
    /*
    * 获取操作策略URI
    * 
    * 返回值: AuthUri 操作策略URI
    */
    getOpPolicyUri(): AuthUri
    
    /*
    * 获取操作服务条款URI
    * 
    * 返回值: AuthUri 操作服务条款URI
    */
    getOpTosUri(): AuthUri

}
```
#### 9.5 AuthorizationManagementRequest

```AuthorizationManagementRequest
public classinterface AuthorizationManagementRequest {
    /*
    * JSON序列化
    * 
    * 返回值: JsonObject JSON对象
    */
    jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * 返回值: String JSON字符串
    */
    jsonSerializeString(): String
    
    /*
    * 获取状态
    * 
    * 返回值: String 状态
    */
    getState(): String
    
    /*
    * 转换为URI
    * 
    * 返回值: Uri URI对象
    */
    toUri(): Uri
}
```
#### 9.6 AuthorizationManagementResponse

```AuthorizationManagementResponse
public abstract class AuthorizationManagementResponse {
    /*
    * 获取状态
    * 
    * 返回值: String 状态
    */
    getState(): String
    
    /*
    * JSON序列化
    * 
    * 返回值: JsonObject JSON对象
    */
    jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * 返回值: String JSON字符串
    */
    jsonSerializeString(): String

}
```
#### 9.7 AuthorizationManagementUtil

```AuthorizationManagementUtil
public class AuthorizationManagementUtil {

    /*
    * 生成随机状态
    * 
    * 返回值: String 随机状态
    */
    generateRandomState(): String
    
    /*
    * 获取请求类型
    * 
    * 参数:
    *   request - AuthorizationManagementRequest 授权管理请求
    * 
    * 返回值: ?String 请求类型
    */
    requestTypeFor(request: AuthorizationManagementRequest): ?String
    
    /*
    * 从JSON字符串获取请求
    * 
    * 参数:
    *   jsonStr - String JSON字符串
    *   t - String 类型
    * 
    * 返回值: AuthorizationManagementRequest 授权管理请求
    */
    requestFrom(jsonStr: String, t: String): AuthorizationManagementRequest
    
    /*
    * 从请求和URI获取响应
    * 
    * 参数:
    *   request - AuthorizationManagementRequest 授权管理请求
    *   uri - Uri URI
    * 
    * 返回值: AuthorizationManagementResponse 授权管理响应
    */
    responseWith(request: AuthorizationManagementRequest, uri: Uri): AuthorizationManagementResponse
    
    /*
    * 从意图获取响应
    * 
    * 参数:
    *   dataIntent - Intent 数据意图
    * 
    * 返回值: ?AuthorizationManagementResponse 授权管理响应
    */
    responseFrom(dataIntent: Intent): ?AuthorizationManagementResponse

}
```

#### 9.8 AuthorizationService

```AuthorizationService
public class AuthorizationService {

    /*
    * 创建授权服务实例
    */
    public AuthorizationService()
    
    /*
    * 执行令牌请求
    *
    * 参数 - request 令牌请求
    * 参数 - callback 回调函数，处理令牌响应或授权异常
    *
    * 返回值 - void
    */
    public func performTokenRequest(request: TokenRequest, callback: (?TokenResponse, ?AuthorizationException) -> Bool)
    
    /*
    * 执行令牌请求
    *
    * 参数 - request 令牌请求
    * 参数 - clientAuthentication 客户端认证信息
    * 参数 - callback 回调函数，处理令牌响应或授权异常
    *
    * 返回值 - void
    */
    public func performTokenRequest(request: TokenRequest, clientAuthentication: ClientAuthentication, callback: (?TokenResponse, ?AuthorizationException) -> Bool)

}
```

#### 9.9 GrantTypeValues

```GrantTypeValues
public class GrantTypeValues {

    public static let AUTHORIZATION_CODE: String = "authorization_code"

    public static let IMPLICIT: String = "implicit"

    public static let REFRESH_TOKEN: String = "refresh_token"
}

```

#### 9.10 NoClientAuthentication

```NoClientAuthentication
public class NoClientAuthentication <: ClientAuthentication {
    
    /*
    * 默认实例
    */
    public static let INSTANCE: NoClientAuthentication
    
    /*
    * 认证方式名称
    */
    public static let NAME: String = "none"

    /*
    * 获取请求头信息
    *
    * 参数 - clientId 客户端ID
    *
    * 返回值 - Map<String, String> 请求头映射
    */
    public override func getRequestHeaders(clientId: String): Map<String, String>
    
    /*
    * 获取请求参数
    *
    * 参数 - clientId 客户端ID
    *
    * 返回值 - Map<String, String> 请求参数映射
    */
    public override func getRequestParameters(clientId: String): Map<String, String>

}

```
#### 9.11 Pair

```Pair
public class Pair {
    /*
    * 创建键值对对象
    *
    * 参数 - key 键
    * 参数 - value 值
    */
    public init(key: String, value: String)
    
    /*
    * 获取键
    *
    * 返回值 - String
    */
    public func getKey(): String
    
    /*
    * 获取值
    *
    * 返回值 - String
    */
    public func getValue(): String
    
    /*
    * 比较两个Pair对象是否相等
    *
    * 参数 - that 另一个Pair对象
    *
    * 返回值 - Bool
    */
    public operator func ==(that: Pair): Bool
}

```

#### 9.12 AuthUri
```AuthUri
public abstract class AuthUri {
    /*
    * 判断URI是否为不透明的
    *
    * 返回值 - Bool
    */
    public func isOpaque(): Bool

    /*
    * 获取解码后的用户信息
    *
    * 返回值 - String
    */
    public func getUserInfo(): String

    /*
    * 获取编码后的用户信息
    *
    * 返回值 - String
    */
    public func getEncodedUserInfo(): String

    /*
    * 获取主机名
    *
    * 返回值 - String
    */
    public func getHost(): String

    /*
    * 获取端口号
    *
    * 返回值 - Int64
    */
    public func getPort(): Int64

    /*
    * 获取查询参数名称集合
    *
    * 返回值 - TreeSet<String>
    *
    * 异常 - IllegalArgumentException 如果URI是不透明的
    */
    public func getQueryParameterNames(): TreeSet<String>

    /*
    * 根据键获取查询参数值列表
    *
    * 参数 - key 查询参数的键
    *
    * 返回值 - ArrayList<String>
    *
    * 异常 - IllegalArgumentException 如果URI是不透明的
    * 异常 - NoneValueException 如果键为空
    */
    public func getQueryParameters(key: String): ArrayList<String>

    /*
    * 根据键获取查询参数值
    *
    * 参数 - key 查询参数的键
    *
    * 返回值 - String
    *
    * 异常 - IllegalArgumentException 如果URI是不透明的
    * 异常 - NoneValueException 如果键为空
    */
    public func getQueryParameter(key: String): String

    /*
    * 判断URI是否为分层的
    *
    * 返回值 - Bool
    */
    public func isHierarchical(): Bool

    /*
    * 获取URI的方案部分
    *
    * 返回值 - String
    */
    public func getScheme(): String

    /*
    * 获取URI的方案特定部分（解码后）
    *
    * 返回值 - String
    */
    public func getSchemeSpecificPart(): String

    /*
    * 获取URI的方案特定部分（编码后）
    *
    * 返回值 - String
    */
    public func getEncodedSchemeSpecificPart(): String

    /*
    * 获取URI的权限部分（解码后）
    *
    * 返回值 - String
    */
    public func getAuthority(): String

    /*
    * 获取URI的权限部分（编码后）
    *
    * 返回值 - String
    */
    public func getEncodedAuthority(): String

    /*
    * 获取URI的路径部分（解码后）
    *
    * 返回值 - String
    */
    public func getPath(): String

    /*
    * 获取URI的路径部分（编码后）
    *
    * 返回值 - String
    */
    public func getEncodedPath(): String

    /*
    * 获取URI的查询部分（解码后）
    *
    * 返回值 - String
    */
    public func getQuery(): String

    /*
    * 获取URI的查询部分（编码后）
    *
    * 返回值 - String
    */
    public func getEncodedQuery(): String

    /*
    * 获取URI的片段部分（解码后）
    *
    * 返回值 - String
    */
    public func getFragment(): String

    /*
    * 获取URI的片段部分（编码后）
    *
    * 返回值 - String
    */
    public func getEncodedFragment(): String

    /*
    * 将URI转换为字符串表示
    *
    * 返回值 - String
    */
    public func toString(): String

    /*
    * 创建URI构建器
    *
    * 返回值 - Uri_Builder
    */
    public func buildUpon(): Uri_Builder

    /*
    * 从部分组件创建URI
    *
    * 参数 - scheme URI方案
    * 参数 - ssp 方案特定部分
    * 参数 - fragment 片段标识符
    *
    * 返回值 - AuthUri
    *
    * 异常 - NoneValueException 如果scheme或ssp为空
    */
    public static func fromParts(scheme: String, ssp: String, fragment: String): AuthUri

    /*
    * 解析URI字符串
    *
    * 参数 - uriString 需要解析的URI字符串
    *
    * 返回值 - AuthUri
    */
    public static func parse(uriString: String): AuthUri

    /*
    * 对字符串进行URL编码
    *
    * 参数 - s 需要编码的字符串
    *
    * 返回值 - String
    */
    public static func encode(s: String): String

    /*
    * 对字符串进行URL编码，允许指定不需要编码的字符
    *
    * 参数 - s 需要编码的字符串
    * 参数 - allow 不需要编码的字符集合
    *
    * 返回值 - String
    */
    public static func encode(s: String, allow: String): String

    /*
    * 对URL编码的字符串进行解码
    *
    * 参数 - s 需要解码的字符串
    *
    * 返回值 - String
    */
    public static func decode(s: String): String

    /*
    * 对URL编码的字符串进行解码
    *
    * 参数 - s 需要解码的字符串
    * 参数 - convertPlus 是否将加号转换为空格
    * 参数 - throwOnFailure 解码失败时是否抛出异常
    *
    * 返回值 - String
    */
    public static func decode(s: String, convertPlus: Bool, throwOnFailure: Bool): String
}

public class Uri_Builder {
    /*
    * 构造一个新的Uri_Builder实例
    */
    public Uri_Builder()

    /*
    * 设置URI的scheme部分
    *
    * 参数 - scheme URI的scheme
    *
    * 返回值 - Uri_Builder
    */
    public func setScheme(scheme: String): Uri_Builder

    /*
    * 设置URI的不透明部分（解码后的值）
    *
    * 参数 - opaquePart URI的不透明部分
    *
    * 返回值 - Uri_Builder
    */
    public func decodedOpaquePart(opaquePart: String): Uri_Builder

    /*
    * 设置URI的不透明部分（编码后的值）
    *
    * 参数 - opaquePart URI的不透明部分
    *
    * 返回值 - Uri_Builder
    */
    public func encodedOpaquePart(opaquePart: String): Uri_Builder

    /*
    * 设置URI的authority部分（解码后的值）
    *
    * 参数 - authority URI的authority部分
    *
    * 返回值 - Uri_Builder
    */
    public func decodedAuthority(authority: String): Uri_Builder

    /*
    * 设置URI的authority部分（编码后的值）
    *
    * 参数 - authority URI的authority部分
    *
    * 返回值 - Uri_Builder
    */
    public func encodedAuthority(authority: String): Uri_Builder

    /*
    * 设置URI的path部分（解码后的值）
    *
    * 参数 - path URI的path部分
    *
    * 返回值 - Uri_Builder
    */
    public func decodedPath(path: String): Uri_Builder

    /*
    * 设置URI的path部分（编码后的值）
    *
    * 参数 - path URI的path部分
    *
    * 返回值 - Uri_Builder
    */
    public func encodedPath(path: String): Uri_Builder

    /*
    * 向URI的path部分追加一个解码后的路径段
    *
    * 参数 - newSegment 要追加的路径段
    *
    * 返回值 - Uri_Builder
    */
    public func appendDecodedPath(newSegment: String): Uri_Builder

    /*
    * 向URI的path部分追加一个编码后的路径段
    *
    * 参数 - newSegment 要追加的路径段
    *
    * 返回值 - Uri_Builder
    */
    public func appendEncodedPath(newSegment: String): Uri_Builder

    /*
    * 设置URI的query部分（解码后的值）
    *
    * 参数 - query URI的query部分
    *
    * 返回值 - Uri_Builder
    */
    public func decodedQuery(query: String): Uri_Builder

    /*
    * 设置URI的query部分（编码后的值）
    *
    * 参数 - query URI的query部分
    *
    * 返回值 - Uri_Builder
    */
    public func encodedQuery(query: String): Uri_Builder

    /*
    * 设置URI的fragment部分（解码后的值）
    *
    * 参数 - fragment URI的fragment部分
    *
    * 返回值 - Uri_Builder
    */
    public func decodedFragment(fragment: String): Uri_Builder

    /*
    * 设置URI的fragment部分（编码后的值）
    *
    * 参数 - fragment URI的fragment部分
    *
    * 返回值 - Uri_Builder
    */
    public func encodedFragment(fragment: String): Uri_Builder

    /*
    * 向URI的query部分追加一个参数
    *
    * 参数 - key 参数名
    * 参数 - value 参数值
    *
    * 返回值 - Uri_Builder
    */
    public func appendQueryParameter(key: String, value: String): Uri_Builder

    /*
    * 清除URI的query部分
    *
    * 返回值 - Uri_Builder
    */
    public func clearQuery(): Uri_Builder

    /*
    * 根据当前设置构建AuthUri实例
    *
    * 返回值 - AuthUri
    *
    * 异常 - NoneValueException 如果是不透明URI但没有设置scheme
    */
    public func build(): AuthUri
}
```

### 10. 其他接口
#### 10.1 JsonUtil
```
public class JsonUtil {
    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值(Int64值转成string，再转成JsonValue)
    *
    */
    public static func put(json: JsonObject, field: String, value: Int64): Unit
    
    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值(转成JsonValue)
    *
    */
    public static func put(json: JsonObject, field: String, value: String): Unit

    
    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值
    *
    */
    public static func put(json: JsonObject, field: String, value: JsonValue): Unit

    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值
    *
    */
    public static func put(json: JsonObject, field: String, value: JsonObject): Unit
    
    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值(Int64值转成string，再转成JsonValue)
    *
    */
    public static func putIfNotNull(json: JsonObject, field: String, value: ?Int64): Unit
    
    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值(转成JsonValue)
    *
    */
    public static func putIfNotNull(json: JsonObject, field: String, value: ?String): Unit
    
    
    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值(Uri值转成string,再转成JsonValue)
    *
    */
    public static func putIfNotNull(json: JsonObject, field: String, value: ?Uri): Unit
        
    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值
    *
    */
    public static func putIfNotNull(json: JsonObject, field: String, value: ?JsonObject): Unit
    
    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值(Array<String>值转成string,再转成JsonArray)
    *
    */
    static func putIfNotNull(json: JsonObject, field: String, value: ?Array<String>): Unit
    
    /*
    * json对象加入指定数据
    *
    * 参数 - json json对象
    * 参数 - field 加入数据的key值
    * 参数 - value 加入数据key的映射值(Map<String, String>遍历转成JsonObject)
    *
    */
    static func putIfNotNull(json: JsonObject, field: String, value: ?Map<String, String>): Unit
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - String json中key所映射的值
    */
    public static func getString(json: JsonObject, field: String): String
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - String json中key所映射的值
    */
    public static func getStringIfDefined(json: JsonObject, field: String): String
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - ArrayList<String> json中key所映射的值
    */
    public static func getStringListIfDefined(json: JsonObject, field: String): ArrayList<String>
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - Uri json中key所映射的值
    */
    public static func getUri(json: JsonObject, field: String): Uri
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - Option<Uri> json中key所映射的值
    */
    public static func getUriIfDefined(json: JsonObject, field: String): Option<Uri>
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - Int64 json中key所映射的值
    */
    public static func getInt64IfDefined(json: JsonObject, field: String): Int64
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - ArrayList<String> json中key所映射的值
    */
    public static func getStringList(json: JsonObject, field: String): ArrayList<String>
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - ArrayList<Uri> json中key所映射的值
    */
    public static func getUriList(json: JsonObject, field: String): ArrayList<Uri>
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - Map<String, String> json中key所映射的值
    */
    public static func getStringMap(json: JsonObject, field: String): Map<String, String>
    
    /*
    * 返回json对象指定key的值
    *
    * 参数 - json 操作的json对象
    * 参数 - field 检索数据的key值
    *
    * 返回值 - JsonObject json中key所映射的值
    */
    public static func getJsonObjectIfDefined(json: JsonObject, field: String): JsonObject
    
    /*
    * 将JsonArray转化成ArrayList
    *
    * 参数 - jsonArray 操作的jsonArray对象
    *
    * 返回值 - ArrayList jsonArray对象转化后的值
    */
    public static func toStringList(jsonArray: JsonArray): ArrayList<String>
    
    /*
    * 返回json对象转化成HashMap对象
    *
    * 参数 - json 操作的json对象
    *
    * 返回值 - HashMap
    */
    public static func toMap(json: JsonObject): HashMap<String, String>
    
    /*
    * 返回json对象转化成ArrayList对象
    *
    * 参数 - jsonArray 操作的json对象
    *
    * 返回值 - ArrayList
    */
    public static func toList(jsonArray: JsonArray): ArrayList<String>
    
    /*
    * 返回json对象转化成ArrayList对象
    *
    * 参数 - jsonArray 操作的json对象
    *
    * 返回值 - ArrayList
    */
    public static func toUriList(jsonArray: JsonArray): ArrayList<Uri>
    
    /*
    * 将Array<String>转化成JsonArray
    *
    * 参数 - list 操作的Array<String>对象
    *
    * 返回值 - 转化成JsonArray
    */
    public static func toJsonArray(list: Array<String>): JsonArray
    
    /*
    * 将Array<Uri>转化成JsonArray
    *
    * 参数 - list 操作的Array<Uri>对象
    *
    * 返回值 - 转化成JsonArray
    */
    public static func toJsonArray(list: Array<Uri>): JsonArray
    
    /*
    * 将map转化成JsonObject对象
    *
    * 参数 - map 待转化的map对象
    *
    * 返回值 - JsonObject
    */
    public static func mapToJsonObject(map: Map<String, String>): JsonObject
    
    /*
    */
    public static func get<T>(json: JsonObject, field: String): Unit
    
    /*
    */
    public static func get(): Unit
}

open class Field<T> {
    /*
    * 初始化Field
    *
    * 参数 - key 
    * 参数 - defaultValue
    */
    public init(key: String, defaultValue: ?T)
    
    /*
    * 获取defaultValue值
    *
    * 参数 - value 待转化的map对象
    *
    * 返回值 - T
    */
    public open func convert(value: JsonValue): T
}

class UriField <: Field<Uri> {
    /*
    * 初始化UriField
    *
    * 参数 - key 
    * 参数 - defaultValue
    */
    public init(key: String, defaultValue: Uri)
    
    /*
    * 初始化UriField
    *
    * 参数 - key 
    */
    public init(key: String)
    
    /*
    * 获取Uri()
    *
    * 参数 - value
    *
    * 返回值 - Uri
    */
    public override func convert(value: JsonValue): Uri
}

class StringField <: Field<String> {
    /*
    * 初始化StringField
    *
    * 参数 - key 
    * 参数 - defaultValue
    */
    public init(key: String, defaultValue: String)
    
    /*
    * 初始化StringField
    *
    * 参数 - key 
    */
    public init(key: String)
    
    /*
    * 获取value值
    *
    * 参数 - value 
    *
    * 返回值 - value的String值
    */
    public override func convert(value: JsonValue): String
}

class BoolField <: Field<Bool> {
    /*
    * 初始化BoolField
    *
    * 参数 - key 
    */
    public init(key: String, defaultValue: Bool)
    
    /*
    * 获取value的Bool类型值
    *
    * 参数 - value
    *
    * 返回值 - Bool
    */
    public override func convert(value: JsonValue): Bool
}

open class ListField<T> {
    /*
    * 初始化ListField
    *
    * 参数 - key 
    * 参数 - defaultValue
    */
    public init(key: String, defaultValue: ArrayList<T>)
    
    /*
    * 获取defaultValue[0]
    *
    * 参数 - value
    *
    * 返回值 - T
    */
    public override func convert(value: JsonValue): T
}

class StringListField <: ListField<String> {
    /*
    * 初始化UriField
    *
    * 参数 - key 
    * 参数 - defaultValue
    */
    public init(key: String, defaultValue: ArrayList<String>)
    
    /*
    * 初始化UriField
    *
    * 参数 - key 
    */
    public init(key: String)
    
    /*
    * 获取value的值转化成字符串
    *
    * 参数 - value
    *
    * 返回值 - String
    */
    public override func convert(value: JsonValue): String
}
```

#### 10.2 Utils
```Utils
class Utils {
    /*
    * 
    * 参数 - input
    * 
    * 返回值 - Unit
    */
    public static func readInputStream(input: InputStream): Unit
    
    /*
    * 
    * 参数 - input
    * 
    * 返回值 - Unit
    */
    public static func closeQuietly(input: InputStream): Unit

}

```

#### 10.3 UriUtil
```UriUtil
public class UriUtil {
    /*
    * 解析uri
    * 
    * 参数 - uri uri
    * 
    * 返回值 - Option<AuthUri>
    */
    public static func parseUriIfAvailable(uri: String): Option<AuthUri>

    /*
    * 如果不为空，追加查询参数
    * 
    * 参数 - builder
    * 参数 - paramName
    * 参数 - value
    * 
    * 返回值 - Uri_Builder
    */
    public static func appendQueryParameterIfNotNull(builder: Uri_Builder, paramName: String, value: String): Uri_Builder

    /*
    * 查找Int64类型的参数
    * 
    * 参数 - uri
    * 参数 - param
    * 
    * 返回值 - Option<Int64>
    */
    public static func getInt64QueryParameter(uri: AuthUri, param: String): Option<Int64>
    
    /*
    * 从map参数中编码url
    * 
    * 参数 - parameters
    * 
    * 返回值 - String
    */
    public static func formUrlEncode(parameters: Map<String, String>): String
        
    /*
    * 从String参数中编码url
    * 
    * 参数 - value
    * 
    * 返回值 - String
    */
    public static func formUrlEncodeValue(value: String): String
            
    /*
    * 从String参数中解码url
    * 
    * 参数 - encoded
    * 
    * 返回值 - ArrayList<Pair>
    */
    public static func formUrlDecode(encoded: String): ArrayList<Pair>
           
    /*
    * 从String参数中解码url放入map中
    * 
    * 参数 - encoded
    * 
    * 返回值 - HashMap<String, String>
    */
    public static func formUrlDecodeUnique(encoded: String): HashMap<String, String>
}

```

#### 10.4 CodeVerifierUtil

```CodeVerifierUtil
public class CodeVerifierUtil {
    /*
    * 检查代码验证器
    *
    * 参数 - codeVerifier 代码验证器
    *
    * 返回值 - Unit
    */
    public static func checkCodeVerifier(codeVerifier: String): Unit
    
    /*
    * 生成随机码验证器
    *
    * 返回值 - String
    */
    public static func generateRandomCodeVerifier(): String
    
    /*
    * 生成随机代码验证器
    *
    * 参数 - entropySource 生成随机代码验证器的熵源
    * 参数 - entropyBytes 生成随机代码验证器的熵字节数
    * 
    * 返回值 - String
    */
    public static func generateRandomCodeVerifier(entropySource: SecureRandom, entropyBytes: Int64): String
    
    /*
    * 尝试生成代码验证器
    *
    * 参数 - codeVerifier 代码验证器
    * 
    * 返回值 - String
    */
    public static func deriveCodeVerifierChallenge(codeVerifier: String): String
    
    /*
    * 获取代码验证器尝试方法
    * 
    * 返回值 - String
    */
    public static func getCodeVerifierChallengeMethod(): String
```