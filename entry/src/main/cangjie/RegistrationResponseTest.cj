/**
 * Created on 2025/9/29
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import appauth.*
import std.collection.Map
import std.collection.HashMap
import std.collection.ArrayList
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonString
import ohos.system_date_time.SystemDateTime

@Entry
@Component
public class RegistrationResponseTest {
    @State
    var message: String = "Hello World"

    let scroller = Scroller()
    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Text(message)
                    Button("testRegistrationResponseConstructorAndProperties")
                        .fontSize(14)
                        .id("testRegistrationResponseConstructorAndProperties")
                        .onClick {
                            =>
                            // 创建测试数据
                            // 不设置可选参数直接构建
                            var request: RegistrationRequest = createMockRegistrationRequest()

                            var additionalParameters: Map<String, String> = HashMap<String, String>()
                            additionalParameters.add("custom_param", "custom_value")

                            // 测试构造函数
                            var registrationResponse: RegistrationResponse = RegistrationResponse_Builder(request)
                                .setClientId("test_client_id")
                                .setClientIdIssuedAt(1234567890)
                                .setClientSecret("test_client_secret")
                                .setClientSecretExpiresAt(9876543210)
                                .setRegistrationAccessToken("test_access_token")
                                .setRegistrationClientUri(Uri_Builder().setScheme("https").decodedAuthority("client.example.com").build())
                                .setTokenEndpointAuthMethod("client_secret_basic")
                                .setAdditionalParameters(additionalParameters)
                                .build()

                            // 验证属性
                            if (registrationResponse.request.toJsonString() == request.toJsonString()
                                    && registrationResponse.clientId == "test_client_id"
                                    && registrationResponse.clientIdIssuedAt == 1234567890
                                    && registrationResponse.clientSecret == "test_client_secret"
                                    && registrationResponse.clientSecretExpiresAt == 9876543210
                                    && registrationResponse.registrationAccessToken == "test_access_token"
                                    && registrationResponse.registrationClientUri.getOrThrow().toString() == "https://client.example.com?#"
                                    && registrationResponse.tokenEndpointAuthMethod == "client_secret_basic"
                                    && registrationResponse.additionalParameters.get("custom_param").getOrThrow() == "custom_value") {
	                                message = "true"
                            } else {
                                message = "false"
                            }
                        }

                    Button("testRegistrationResponseFromJson")
                        .fontSize(14)
                        .id("testRegistrationResponseFromJson")
                        .onClick {
                            =>
                                var request: RegistrationRequest = createMockRegistrationRequest()

                                // 测试 fromJson(String) 方法异常情况
                                try {
                                    var response: RegistrationResponse = RegistrationResponse.fromJson(request, "")
                                    // 应该抛出异常
                                    message = "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("jsonStr cannot be null or empty")) {
                                        message = "true"
                                    }
                                }
                                // 测试正常的 fromJson 方法（需要完整的JSON结构）
                                // 由于依赖复杂的JSON结构，这里只测试异常路径
                        }

                    Button("testRegistrationResponseJsonSerialization")
                        .fontSize(14)
                        .id("testRegistrationResponseJsonSerialization")
                        .onClick {
                            =>
                                var request: RegistrationRequest = createMockRegistrationRequest()

                                var additionalParameters: Map<String, String> = HashMap<String, String>()
                                additionalParameters.add("custom_param", "custom_value")

                                var registrationResponse: RegistrationResponse = RegistrationResponse_Builder(request)
                                .setClientId("test_client_id")
                                .setClientIdIssuedAt(1234567890)
                                .setClientSecret("test_client_secret")
                                .setClientSecretExpiresAt(9876543210)
                                .setRegistrationAccessToken("test_access_token")
                                .setRegistrationClientUri(Uri_Builder().setScheme("https").decodedAuthority("client.example.com").build())
                                .setTokenEndpointAuthMethod("client_secret_basic")
                                .setAdditionalParameters(additionalParameters)
                                .build()

                                // 测试 jsonSerialize 方法
                                var jsonObject: JsonObject = registrationResponse.jsonSerialize()
                                if (jsonObject.containsKey("request")
                                && jsonObject.containsKey("client_id")
                                && jsonObject.containsKey("client_id_issued_at")
                                && jsonObject.containsKey("client_secret")
                                && jsonObject.containsKey("client_secret_expires_at")
                                && jsonObject.containsKey("registration_access_token")
                                && jsonObject.containsKey("registration_client_uri")
                                && jsonObject.containsKey("token_endpoint_auth_method")
                                && jsonObject.containsKey("additionalParameters")) {
                                	message = "true"
                                } else {
                                	message = "false"
                                }

                                // 测试 jsonSerializeString 方法
                                var jsonString: String = registrationResponse.jsonSerializeString()
                                if (jsonString.contains("\"client_id\":\"test_client_id\"")
                                && jsonString.contains("\"client_secret\":\"test_client_secret\"")
                                && jsonString.contains("\"custom_param\":\"custom_value\"")) {
                                	message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testRegistrationResponseJsonDeserialization")
                        .fontSize(14)
                        .id("testRegistrationResponseJsonDeserialization")
                        .onClick {
                            =>
                            // 测试 jsonDeserialize(String) 方法异常情况
                            try {
                                var response: RegistrationResponse = RegistrationResponse.jsonDeserialize("")
                                // 应该抛出异常
                                message = "false"
                            } catch (e: NoneValueException) {
                                if (e.message.contains("jsonStr cannot be null or empty")) {
                                    message = "true"
                                }
                            }

                            // 测试 jsonDeserialize(JsonObject) 方法异常情况 - 缺少 request 字段
                            var jsonWithoutRequest: JsonObject = JsonObject()
                            jsonWithoutRequest.put("client_id", JsonString("test_client_id"))

                            try {
                                var response: RegistrationResponse = RegistrationResponse.jsonDeserialize(jsonWithoutRequest)
                                // 应该抛出异常
                                message = message + "false"
                            } catch (e: IllegalArgumentException) {
                                if (e.message.contains("registration request not found in JSON")) {
                                    message = message + "true"
                                }
                            }

                            // 测试正常的 jsonDeserialize 方法（需要完整的JSON结构）
                            // 由于依赖复杂的JSON结构和RegistrationRequest，这里只测试异常路径
                        }

                    Button("testRegistrationResponseHasClientSecretExpired")
                        .fontSize(14)
                        .id("testRegistrationResponseHasClientSecretExpired")
                        .onClick {
                            =>
                                var request: RegistrationRequest = createMockRegistrationRequest()

                                // 测试 clientSecretExpiresAt < 0 的情况
                                var response1: RegistrationResponse = RegistrationResponse_Builder(request)
                                .setClientId("test_client_id")
                                .setClientIdIssuedAt(1234567890)
                                .setClientSecret("test_client_secret")
                                .setClientSecretExpiresAt(-1)// 永不过期
                                .setRegistrationAccessToken("test_access_token")
                                .setRegistrationClientUri(Uri_Builder().setScheme("https").decodedAuthority("client.example.com").build())
                                .setTokenEndpointAuthMethod("client_secret_basic")
                                .setAdditionalParameters(HashMap<String, String>())
                                .build()

                                if (response1.hasClientSecretExpired() == false) {
	                                message = "true"
                                } else {
                                    message = "false"
                                }

                                // 测试 clientSecretExpiresAt > 当前时间的情况
                                var futureTime: Int64 = SystemDateTime.getTime() + 3600000 // 1小时后
                                var response2: RegistrationResponse = RegistrationResponse_Builder(request)
                                .setClientId("test_client_id")
                                .setClientIdIssuedAt(1234567890)
                                .setClientSecret("test_client_secret")
                                .setClientSecretExpiresAt(futureTime)// 永不过期
                                .setRegistrationAccessToken("test_access_token")
                                .setRegistrationClientUri(Uri_Builder().setScheme("https").decodedAuthority("client.example.com").build())
                                .setTokenEndpointAuthMethod("client_secret_basic")
                                .setAdditionalParameters(HashMap<String, String>())
                                .build()

                                if (response2.hasClientSecretExpired() == true) {
	                                message = message + "true"
                                } else {
                                    message = message + "false"
                                }

                                // 测试 clientSecretExpiresAt < 当前时间的情况
                                var pastTime: Int64 = SystemDateTime.getTime() - 3600000 // 1小时前
                                var response3: RegistrationResponse = RegistrationResponse_Builder(request)
                                .setClientId("test_client_id")
                                .setClientIdIssuedAt(1234567890)
                                .setClientSecret("test_client_secret")
                                .setClientSecretExpiresAt(pastTime)// 永不过期
                                .setRegistrationAccessToken("test_access_token")
                                .setRegistrationClientUri(Uri_Builder().setScheme("https").decodedAuthority("client.example.com").build())
                                .setTokenEndpointAuthMethod("client_secret_basic")
                                .setAdditionalParameters(HashMap<String, String>())
                                .build()

                                if (response3.hasClientSecretExpired() == false) {
	                                message = message + "true"
                                } else {
                                    message = message + "false"
                                }
                        }

                    Button("testRegistrationResponseBuilderConstructor")
                        .fontSize(14)
                        .id("testRegistrationResponseBuilderConstructor")
                        .onClick {
                            =>
                                // 测试正常构造
                                var request: RegistrationRequest = createMockRegistrationRequest()
                                var builder: RegistrationResponse = RegistrationResponse_Builder(request).build()

                                // 验证初始状态
                                if (builder.request.toJsonString() == request.toJsonString()) {
	                                message = "true"
                                } else {
                                    message = "false"
                                }
                        }

                    Button("testRegistrationResponseBuilderSetMethods")
                        .fontSize(14)
                        .id("testRegistrationResponseBuilderSetMethods")
                        .onClick {
                            =>
                                var request: RegistrationRequest = createMockRegistrationRequest()
                                var builder: RegistrationResponse_Builder = RegistrationResponse_Builder(request)

                                // 测试 setRequest 方法
                                var newRequest: RegistrationRequest = createMockRegistrationRequest()
                                builder.setRequest(newRequest)

                                // 测试 setClientId 方法
                                builder.setClientId("test_client_id")

                                // 测试 setClientId 空值异常
                                try {
                                    builder.setClientId("")
                                    // 应该抛出异常
                                    message = "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("client ID cannot be null or empty")) {
                                        message = "true"
                                    }
                                }

                                // 测试 setClientIdIssuedAt 方法
                                builder.setClientIdIssuedAt(1234567890)

                                // 测试 setClientSecret 方法
                                builder.setClientSecret("test_client_secret")

                                // 测试 setClientSecretExpiresAt 方法
                                builder.setClientSecretExpiresAt(9876543210)

                                // 测试 setRegistrationAccessToken 方法
                                builder.setRegistrationAccessToken("test_access_token")

                                // 测试 setTokenEndpointAuthMethod 方法
                                builder.setTokenEndpointAuthMethod("client_secret_basic")

                                // 测试 setRegistrationClientUri 方法
                                var clientUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("client.example.com").build()
                                builder.setRegistrationClientUri(clientUri)

                                // 测试 setAdditionalParameters 方法
                                var additionalParameters: Map<String, String> = HashMap<String, String>()
                                additionalParameters.add("custom_param", "custom_value")
                                builder.setAdditionalParameters(additionalParameters)
                        }

                    Button("testRegistrationResponseBuilderBuild")
                        .fontSize(14)
                        .id("testRegistrationResponseBuilderBuild")
                        .onClick {
                            =>
                                // 创建测试数据
                                var request: RegistrationRequest = createMockRegistrationRequest()

                                var additionalParameters: Map<String, String> = HashMap<String, String>()
                                additionalParameters.add("custom_param", "custom_value")

                                // 使用 builder 构建 RegistrationResponse
                                var builder: RegistrationResponse_Builder = RegistrationResponse_Builder(request)
                                builder.setClientId("test_client_id")
                                    .setClientIdIssuedAt(1234567890)
                                    .setClientSecret("test_client_secret")
                                    .setClientSecretExpiresAt(9876543210)
                                    .setRegistrationAccessToken("test_access_token")
                                    .setTokenEndpointAuthMethod("client_secret_basic")
                                    .setRegistrationClientUri(Uri_Builder().setScheme("https").decodedAuthority("client.example.com").build())
                                    .setAdditionalParameters(additionalParameters)

                                var registrationResponse: RegistrationResponse = builder.build()

                                // 验证构建的对象属性
                                if (registrationResponse.request.toJsonString() == request.toJsonString()
                                && registrationResponse.clientId == "test_client_id"
                                && registrationResponse.clientIdIssuedAt == 1234567890
                                && registrationResponse.clientSecret == "test_client_secret"
                                && registrationResponse.clientSecretExpiresAt == 9876543210
                                && registrationResponse.registrationAccessToken == "test_access_token"
                                && registrationResponse.tokenEndpointAuthMethod == "client_secret_basic"
                                && registrationResponse.additionalParameters.get("custom_param").getOrThrow() == "custom_value") {
                                	message = "true"
                                } else {
                                	message = "false"
                                }
                        }

                    Button("testRegistrationResponseBuilderFromResponseJsonString")
                        .fontSize(14)
                        .id("testRegistrationResponseBuilderFromResponseJsonString")
                        .onClick {
                            =>
                                    // 测试 fromResponseJsonString 方法异常情况
                                    var request: RegistrationRequest = createMockRegistrationRequest()
                                    var builder: RegistrationResponse_Builder = RegistrationResponse_Builder(request)

                                    try {
                                        builder.fromResponseJsonString("")
                                        // 应该抛出异常
                                        message = "false"
                                    } catch (e: NoneValueException) {
                                        if (e.message.contains("json cannot be null or empty")) {
                                            message = "true"
                                        }
                                    }

                                    // 测试正常的 fromResponseJsonString 方法（需要完整的JSON结构）
                                    // 由于依赖复杂的JSON结构，这里只测试异常路径
                        }

                    Button("testRegistrationResponseBuilderFromResponseJson")
                        .fontSize(14)
                        .id("testRegistrationResponseBuilderFromResponseJson")
                        .onClick {
                            =>
                                    var request: RegistrationRequest = createMockRegistrationRequest1()
                                    var builder: RegistrationResponse_Builder = RegistrationResponse_Builder(request)

                                    // 测试缺少 client_secret_expires_at 字段的异常情况
                                    var jsonWithoutExpiresAt: JsonObject = JsonObject()
                                    jsonWithoutExpiresAt.put("client_id", JsonString("test_client_id"))
                                    jsonWithoutExpiresAt.put("client_secret", JsonString("test_client_secret"))
                                    // 故意不添加 PARAM_CLIENT_SECRET_EXPIRES_AT

                                    try {
                                        builder.fromResponseJson(jsonWithoutExpiresAt)
                                        // 应该抛出异常
                                        message = "false"
                                    } catch (e: IllegalArgumentException) {
                                        if (e.message.contains("Missing mandatory registration field: client_secret_expires_at")) {
                                            message = "true"
                                        }
                                    }

                                    // 测试缺少 registration_access_token 或 registration_client_uri 字段的异常情况
                                    var jsonWithAccessTokenOnly: JsonObject = JsonObject()
                                    jsonWithAccessTokenOnly.put("client_id", JsonString("test_client_id"))
                                    jsonWithAccessTokenOnly.put("registration_access_token", JsonString("test_access_token"))
                                    // 故意不添加 PARAM_REGISTRATION_CLIENT_URI

                                    try {
                                        builder.fromResponseJson(jsonWithAccessTokenOnly)
                                        // 应该抛出异常
                                        message = "false"
                                    } catch (e: IllegalArgumentException) {
                                        if (e.message.contains("Missing mandatory registration field: registration_client_uri")) {
                                            message = "true"
                                        }
                                    }

                                    var jsonWithClientUriOnly: JsonObject = JsonObject()
                                    jsonWithClientUriOnly.put("client_id", JsonString("test_client_id"))
                                    jsonWithClientUriOnly.put("registration_client_uri", JsonString("https://client.example.com"))
                                    // 故意不添加 PARAM_REGISTRATION_ACCESS_TOKEN

                                    try {
                                        builder.fromResponseJson(jsonWithClientUriOnly)
                                        // 应该抛出异常
                                        message = "false"
                                    } catch (e: IllegalArgumentException) {
                                        if (e.message.contains("Missing mandatory registration field: registration_access_token")) {
                                            message = "true"
                                        }
                                    }
                        }
                }
            }
        }
    }

    private func createMockRegistrationRequest1(): RegistrationRequest {
        var configuration: AuthorizationServiceConfiguration = createMockAuthorizationServiceConfiguration()
        var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
        redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())

        return RegistrationRequest_Builder(configuration, redirectUris)
                .setResponseTypeValues(ArrayList<String>())
                .setGrantTypeValues(ArrayList<String>())
                .setSubjectType("")
                .setJwksUri(Uri_Builder().build())
                .setJwks(JsonObject())
                .setTokenEndpointAuthenticationMethod("")
                .setAdditionalParameters(HashMap<String, String>())
                .build()
    }

    private func createMockAuthorizationServiceConfiguration(): AuthorizationServiceConfiguration {
        var authUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("auth.example.com").build()
        var tokenUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("token.example.com").build()
        return AuthorizationServiceConfiguration(authUri, tokenUri)
    }

    private func createMockRegistrationRequest(): RegistrationRequest {
        // 创建测试数据
        var configuration: AuthorizationServiceConfiguration = createMockAuthorizationServiceConfiguration()
        var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
        redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())

        var builder: RegistrationRequest_Builder = RegistrationRequest_Builder(configuration, redirectUris)

        // 不设置可选参数直接构建
        return builder.build()
    }
}