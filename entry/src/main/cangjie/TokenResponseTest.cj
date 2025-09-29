/**
 * Created on 2025/9/24
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import appauth.*
import std.collection.Map
import std.collection.HashMap
import std.collection.Set
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonString
import stdx.encoding.json.JsonValue
import ohos.system_date_time.SystemDateTime

@Entry
@Component
public class TokenResponseTest {
    @State
    var message: String = ""
    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Text(message)
                    Button("testTokenResponseGetScopeSet")
                        .fontSize(14)
                        .id("testTokenResponseGetScopeSet")
                        .onClick {
                            =>
                            var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()

                            // 测试authorization_code类型的构建
                            var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")

                            // 测试正常情况：包含多个scope
                            var request: TokenRequest = builderAuthCode.setGrantType("\"authorization_code\"").build()
                            var additionalParams: Map<String, String> = HashMap<String, String>()

                            var tokenResponse: TokenResponse = TokenResponse_Builder(request)
                            .setTokenType("Bearer")
                            .setAccessToken("test_access_token")
                            .setAccessTokenExpiresIn(1234567890)
                            .setIdToken("test_id_token")
                            .setRefreshToken("test_refresh_token")
                            .setScope("openid profile email")
                            .setAdditionalParameters(additionalParams)
                            .build()

                            var scopeSet: Set<String> = tokenResponse.getScopeSet()
                            if (scopeSet.contains("openid")
                            && scopeSet.contains("profile")
                            && scopeSet.contains("email")
                            && scopeSet.size == 3) {
                                message = "true"
                            } else {
                            	message = "false"
                            }

                            // 测试空scope情况
                            var tokenResponseEmptyScope: TokenResponse = TokenResponse_Builder(request)
                            .setTokenType("Bearer")
                            .setAccessToken("test_access_token")
                            .setAccessTokenExpiresIn(1234567890)
                            .setIdToken("test_id_token")
                            .setRefreshToken("test_refresh_token")
                            .setScope("")
                            .setAdditionalParameters(additionalParams)
                            .build()

                            var emptyScopeSet: Set<String> = tokenResponseEmptyScope.getScopeSet()
                            if (emptyScopeSet.size == 0) {
                                message = message + "true"
                            } else {
                            	message = message + "false"
                            }
                        }

                    Button("testTokenResponseJsonSerialization")
                        .fontSize(14)
                        .id("testTokenResponseJsonSerialization")
                        .onClick {
                            =>
                                var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()

                                // 测试authorization_code类型的构建
                                var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")

                                // 测试JSON序列化
                                var request: TokenRequest = builderAuthCode.setGrantType("\"authorization_code\"").build()
                                var additionalParams: Map<String, String> = HashMap<String, String>()
                                additionalParams.add("custom_param", "custom_value")

                                var tokenResponse: TokenResponse = TokenResponse_Builder(request)
                                .setTokenType("Bearer")
                                .setAccessToken("test_access_token")
                                .setAccessTokenExpiresIn(1234567890)
                                .setIdToken("test_id_token")
                                .setRefreshToken("test_refresh_token")
                                .setScope("openid profile")
                                .setAdditionalParameters(additionalParams)
                                .build()

                                var json: JsonObject = tokenResponse.jsonSerialize()
                                if (json.get("token_type").getOrThrow().toString() == "Bearer"
                                && json.get("access_token").getOrThrow().toString() == "test_access_token"
                                && json.get("expires_at").getOrThrow().asInt().getValue() == 1234567890
                                && json.get("id_token").getOrThrow().toString() == "test_id_token"
                                && json.get("refresh_token").getOrThrow().toString() == "test_refresh_token"
                                && json.get("scope").getOrThrow().toString() == "openid profile") {
                                    message = "true"
                                } else {
                                    message = "false"
                                }
                                // assert(json.getString(TokenResponse.KEY_TOKEN_TYPE).getOrThrow() == "Bearer")
                                // assert(json.getString(TokenResponse.KEY_ACCESS_TOKEN).getOrThrow() == "test_access_token")
                                // assert(json.getInt64(TokenResponse.KEY_EXPIRES_AT).getOrThrow() == 1234567890)
                                // assert(json.getString(TokenResponse.KEY_ID_TOKEN).getOrThrow() == "test_id_token")
                                // assert(json.getString(TokenResponse.KEY_REFRESH_TOKEN).getOrThrow() == "test_refresh_token")
                                // assert(json.getString(TokenResponse.KEY_SCOPE).getOrThrow() == "openid profile")

                                var jsonStr: String = tokenResponse.jsonSerializeString()
                                if (jsonStr.contains("\"token_type\":\"Bearer\"") && jsonStr.contains("\"access_token\":\"test_access_token\"")) {
                                    message = message + "true"
                                } else {
                                    message = message + "false"
                                }

                                // 测试JSON反序列化 (字符串形式)
                                try {
                                    var deserializedResponse: TokenResponse = TokenResponse.jsonDeserialize("")
                                    // assert(false) // 应该抛出异常
                                    message = message + "false"
                                } catch (e: NoneValueException) {
                                    // assert(e.getMessage().contains("jsonStr cannot be null or empty"))
                                    if (e.message.contains("jsonStr cannot be null or empty")) {
                                        message = message + "true"
                                    }
                                }

                                // 测试缺少request的JSON反序列化
                                var jsonWithoutRequest: JsonObject = JsonObject()
                                jsonWithoutRequest.put("token_type", JsonString("Bearer"))

                                try {
                                    var deserializedResponse: TokenResponse = TokenResponse.jsonDeserialize(jsonWithoutRequest)
                                    // assert(false) // 应该抛出异常
                                    message = message + "false"
                                } catch (e: IllegalArgumentException) {
                                    if (e.message.contains("token request not provided and not found in JSON")) {
                                        message = message + "true"
                                    }
                                    // assert(e.getMessage().contains("token request not provided and not found in JSON"))
                                }

                        }

                    Button("testTokenResponseBuilderSetMethods")
                        .fontSize(14)
                        .id("testTokenResponseBuilderSetMethods")
                        .onClick {
                            =>
                                var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()

                                // 测试authorization_code类型的构建
                                var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")

                                // 测试JSON序列化
                                var request: TokenRequest = builderAuthCode.setGrantType("\"authorization_code\"").build()
                                var builder: TokenResponse_Builder = TokenResponse_Builder(request)

                                // 测试setTokenType方法
                                builder.setTokenType("Bearer")

                                // 测试setTokenType空值异常
                                try {
                                    builder.setTokenType("")
                                    // assert(false) // 应该抛出异常
                                    message = message + "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("token type must not be empty if defined")) {
                                        message = message + "true"
                                    }
                                    // assert(e.getMessage().contains("token type must not be empty if defined"))
                                }

                                // 测试setAccessToken方法
                                builder.setAccessToken("test_access_token")

                                // 测试setAccessToken空值异常
                                try {
                                    builder.setAccessToken("")
                                    // assert(false) // 应该抛出异常
                                    message = message + "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("access token cannot be empty if specified")) {
                                        message = message + "true"
                                    }
                                    // assert(e.getMessage().contains("access token cannot be empty if specified"))
                                }

                                // 测试setIdToken方法
                                builder.setIdToken("test_id_token")

                                // 测试setIdToken空值异常
                                try {
                                    builder.setIdToken("")
                                    // assert(false) // 应该抛出异常
                                    message = message + "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("id token must not be empty if defined")) {
                                        message = message + "true"
                                    }
                                    // assert(e.getMessage().contains("id token must not be empty if defined"))
                                }

                                // 测试setRefreshToken方法
                                builder.setRefreshToken("test_refresh_token")

                                // 测试setRefreshToken空值异常
                                try {
                                    builder.setRefreshToken("")
                                    // assert(false) // 应该抛出异常
                                    message = message + "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("refresh token must not be empty if defined")) {
                                        message = message + "true"
                                    }
                                    // assert(e.getMessage().contains("refresh token must not be empty if defined"))
                                }

                                // 测试setScope和setScopes方法
                                builder.setScope("openid profile email")
                                builder.setScopes(["openid", "profile", "email"])

                                // 测试setAccessTokenExpirationTime方法
                                builder.setAccessTokenExpirationTime(1234567890)

                                // 测试setAccessTokenExpiresIn方法
                                var currentTime: Int64 = SystemDateTime.getTime()
                                builder.setAccessTokenExpiresIn(3600) // 1小时后过期
                                // 注意：这个测试可能需要更复杂的验证，因为涉及系统时间

                        }

                    Button("testTokenResponseBuilderSetMethods")
                        .fontSize(14)
                        .id("testTokenResponseBuilderSetMethods")
                        .onClick {
                            =>
                                var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()

                                // 测试authorization_code类型的构建
                                var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")

                                // 测试JSON序列化
                                var request: TokenRequest = builderAuthCode.setGrantType("\"authorization_code\"").build()
                                var builder: TokenResponse_Builder = TokenResponse_Builder(request)

                                // 测试fromResponseJsonString方法
                                var jsonStr: String = "{\"token_type\":\"Bearer\",\"access_token\":\"test_access_token\",\"expires_in\":3600,\"id_token\":\"test_id_token\",\"refresh_token\":\"test_refresh_token\",\"scope\":\"openid profile\"}"
                                builder.fromResponseJsonString(jsonStr)

                                // 测试fromResponseJson方法
                                var jsonObj: JsonObject = JsonValue.fromStr(jsonStr).asObject()
                                builder.fromResponseJson(jsonObj)

                                var tokenResponse: TokenResponse = builder.build()
                                if (tokenResponse.tokenType == "Bearer"
                                && tokenResponse.accessToken == "test_access_token"
                                && tokenResponse.idToken == "test_id_token"
                                && tokenResponse.refreshToken == "test_refresh_token"
                                && tokenResponse.scope == "openid profile") {
                                    message = "true"
                                } else {
                                    message = "false"
                                }
                                // assert(tokenResponse.tokenType == "Bearer")
                                // assert(tokenResponse.accessToken == "test_access_token")
                                // assert(tokenResponse.idToken == "test_id_token")
                                // assert(tokenResponse.refreshToken == "test_refresh_token")
                                // assert(tokenResponse.scope == "openid profile")
                        }

                    Button("testTokenResponseBuilderBuild")
                        .fontSize(14)
                        .id("testTokenResponseBuilderBuild")
                        .onClick {
                            =>
                                var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()

                                // 测试authorization_code类型的构建
                                var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")

                                // 测试JSON序列化
                                var request: TokenRequest = builderAuthCode.setGrantType("\"authorization_code\"").build()
                                var builder: TokenResponse_Builder = TokenResponse_Builder(request)
                                // 设置所有必要参数
                                builder.setTokenType("Bearer")
                                    .setAccessToken("test_access_token")
                                    .setIdToken("test_id_token")
                                    .setRefreshToken("test_refresh_token")
                                    .setScope("openid profile email")
                                    .setAccessTokenExpirationTime(1234567890)

                                // 添加附加参数
                                var additionalParams: Map<String, String> = HashMap<String, String>()
                                additionalParams.add("custom_param", "custom_value")
                                builder.setAdditionalParameters(additionalParams)

                                // 构建TokenResponse对象
                                var tokenResponse: TokenResponse = builder.build()

                                if (tokenResponse.tokenType == "Bearer"
                                && tokenResponse.accessToken == "test_access_token"
                                && tokenResponse.accessTokenExpirationTime == 1234567890
                                && tokenResponse.idToken == "test_id_token"
                                && tokenResponse.refreshToken == "test_refresh_token"
                                && tokenResponse.scope == "email openid profile"
                                && tokenResponse.additionalParameters.get("custom_param").getOrThrow() == "custom_value"
                                && tokenResponse.request.clientId == request.clientId) {
                                    message = "true"
                                } else {
                                    message = "false"
                                }
                                // assert(tokenResponse.tokenType == "Bearer")
                                // assert(tokenResponse.accessToken == "test_access_token")
                                // assert(tokenResponse.accessTokenExpirationTime == 1234567890)
                                // assert(tokenResponse.idToken == "test_id_token")
                                // assert(tokenResponse.refreshToken == "test_refresh_token")
                                // assert(tokenResponse.scope == "email openid profile") // 注意TreeSet排序
                                // assert(tokenResponse.additionalParameters.get("custom_param").getOrThrow() == "custom_value")
                                // assert(tokenResponse.request.equals(request))
                        }

                    Button("testTokenResponseBuilderSetAdditionalParameters")
                        .fontSize(14)
                        .id("testTokenResponseBuilderSetAdditionalParameters")
                        .onClick {
                            =>
                                var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()

                                // 测试authorization_code类型的构建
                                var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")

                                // 测试JSON序列化
                                var request: TokenRequest = builderAuthCode.setGrantType("\"authorization_code\"").build()
                                var builder: TokenResponse_Builder = TokenResponse_Builder(request)
                                // 测试正常设置附加参数
                                var additionalParams: Map<String, String> = HashMap<String, String>()
                                additionalParams.add("param1", "value1")
                                additionalParams.add("param2", "value2")

                                builder.setAdditionalParameters(additionalParams)

                                var tokenResponse: TokenResponse = builder.build()

                                if (tokenResponse.additionalParameters.get("param1").getOrThrow() == "value1"
                                && tokenResponse.additionalParameters.get("param2").getOrThrow() == "value2") {
                                    message = "true"
                                } else {
                                    message = "false"
                                }
                                // assert(tokenResponse.additionalParameters.get("param1").getOrThrow() == "value1")
                                // assert(tokenResponse.additionalParameters.get("param2").getOrThrow() == "value2")
                        }
                }
            }
        }
    }
}
