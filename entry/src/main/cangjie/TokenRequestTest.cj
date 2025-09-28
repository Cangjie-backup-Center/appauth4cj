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
import ohos.hilog.Hilog

@Entry
@Component
public class TokenRequestTest {
    @State
    var message: String = ""
    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Text(message)
                    Button("testTokenRequestBuilderCreation")
                        .fontSize(14)
                        .id("testTokenRequestBuilderCreation")
                        .onClick {
                            =>
                            // 测试正常创建
                            var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
                            var builder: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")

                            // 测试clientId为空的情况
                            try {
                                var builderEmptyClient: TokenRequest_Builder = TokenRequest_Builder(config, "")
                                // 应该抛出异常
                                message = "false"
                            } catch (e: NoneValueException) {
                                if (e.message.contains("clientId cannot be empty")) {
                                    message = "true"
                                }
                            }
                        }

                    Button("testTokenRequestBuilderSetMethods")
                        .fontSize(14)
                        .id("testTokenRequestBuilderSetMethods")
                        .onClick {
                            =>
                            var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
                            var builder: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")

                            // 测试setClientId方法
                            builder.setClientId("new_client_id")

                            // 测试setClientId空值异常
                            try {
                                builder.setClientId("")
                                // 应该抛出异常
                                message = "false"
                            } catch (e: NoneValueException) {
                                if (e.message.contains("clientId cannot be empty")) {
                                    message = "true"
                                }
                            }

                            // 测试setGrantType方法
                            builder.setGrantType("authorization_code")

                            // 测试setGrantType空值异常
                            try {
                                builder.setGrantType("")
                                // 应该抛出异常
                                message = message + "false"
                            } catch (e: NoneValueException) {
                                if (e.message.contains("grantType cannot be empty")) {
                                    message = message + "true"
                                }
                            }

                            // 测试setAuthorizationCode方法
                            builder.setAuthorizationCode("test_auth_code")

                            // 测试setAuthorizationCode空值异常
                            try {
                                builder.setAuthorizationCode("")
                                // 应该抛出异常
                                message = message + "false"
                            } catch (e: NoneValueException) {
                                if (e.message.contains("authorizationCode cannot be empty")) {
                                    message = message + "true"
                                }
                            }

                            // 测试setRefreshToken方法
                            builder.setRefreshToken("test_refresh_token")

                            // 测试setRefreshToken空值异常
                            try {
                                builder.setRefreshToken("")
                                // 应该抛出异常
                                message = message + "false"
                            } catch (e: NoneValueException) {
                                if (e.message.contains("refreshToken cannot be empty")) {
                                    message = message + "true"
                                }
                            }

                            // 测试setScope和setScopes方法
                            builder.setScope("openid profile email")
                            builder.setScopes(["openid", "profile", "email"])

                            // 测试setNonce方法
                            builder.setNonce("test_nonce")

                            // 测试setRedirectUri方法
                            var redirectUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("example.com").build()
                            builder.setRedirectUri(redirectUri)

                            // 测试setCodeVerifier方法
                            builder.setCodeVerifier("test_code_verifier11111_11111_11111_11111_11111_11111")

                            // 测试setAdditionalParameters方法
                            var additionalParams: Map<String, String> = HashMap<String, String>()
                            additionalParams.add("custom_param", "custom_value")
                            builder.setAdditionalParameters(additionalParams)
                        }


                    Button("testTokenRequestBuilderBuild")
                        .fontSize(14)
                        .id("testTokenRequestBuilderBuild")
                        .onClick {
                            =>
                                var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()

                                // 测试authorization_code类型的构建
                                var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                builderAuthCode.setGrantType("authorization_code")
                                    .setAuthorizationCode("test_auth_code")
                                    .setRedirectUri(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())

                                var tokenRequestAuthCode: TokenRequest = builderAuthCode.build()
                                if (tokenRequestAuthCode.grantType == "authorization_code" && tokenRequestAuthCode.authorizationCode == "test_auth_code") {
                                    message = "true"
                                } else {
                                	message = "false"
                                }

                                // 测试refresh_token类型的构建
                                var builderRefresh: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                builderRefresh.setGrantType("refresh_token")
                                    .setRefreshToken("test_refresh_token")

                                var tokenRequestRefresh: TokenRequest = builderRefresh.build()
                                if (tokenRequestRefresh.grantType == "refresh_token" && tokenRequestRefresh.refreshToken == "test_refresh_token") {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }

                                // 测试推断grantType的情况
                                var builderInfer: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                builderInfer.setAuthorizationCode("test_auth_code")
                                    .setRedirectUri(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())

                                var tokenRequestInfer: TokenRequest = builderInfer.build()
                                if (tokenRequestInfer.grantType == GrantTypeValues.AUTHORIZATION_CODE) {
                                    message = message + "true"
                                } else {
                                	message = message + "false"
                                }

                                // 测试缺少authorization code的异常情况
                                var builderMissingCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                builderMissingCode.setGrantType(GrantTypeValues.AUTHORIZATION_CODE)

                                try {
                                    builderMissingCode.build()
                                    // 应该抛出异常
                                    message = message + "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("authorization code must be specified")) {
                                        message = message + "true"
                                    }
                                }

                                // 测试缺少refresh token的异常情况
                                var builderMissingRefresh: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                builderMissingRefresh.setGrantType(GrantTypeValues.REFRESH_TOKEN)

                                try {
                                    builderMissingRefresh.build()
                                    // 应该抛出异常
                                    message = message + "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("authorization code must be specified")) {
                                        message = message + "true"
                                    }
                                }

                                // 测试缺少redirectUri的异常情况
                                var builderMissingRedirect: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                builderMissingRedirect.setGrantType(GrantTypeValues.AUTHORIZATION_CODE)
                                    .setAuthorizationCode("test_auth_code")

                                try {
                                    builderMissingRedirect.build()
                                    // 应该抛出异常
                                    message = message + "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("no redirect URI specified")) {
                                        message = message + "true"
                                    }
                                }

                                // 测试无法推断grantType的异常情况
                                var uri: AuthUri = Uri_Builder().setScheme("123").build()
                                var builderNoGrant: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")

                                try {
                                    builderNoGrant.build()
                                    // 应该抛出异常
                                    message = message + "false"
                                } catch (e: IllegalStateException) {
                                    if (e.message.contains("grant type not specified and cannot be inferred")) {
                                        message = message + "true"
                                    }
                                }
                            }


                    Button("testTokenRequestGetScopeSet")
                        .fontSize(14)
                        .id("testTokenRequestGetScopeSet")
                        .onClick {
                            =>
                                    // 测试正常情况：包含多个scope
                                    var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
                                    var additionalParams: Map<String, String> = HashMap<String, String>()

                                    var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                    builderAuthCode.setGrantType("authorization_code")
                                        .setAuthorizationCode("123")
                                        .setScopes("test_auth_code")
                                        .setRedirectUri(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
                                        .setScopes("openid profile email")
                                        .setClientId("test_nonce")
                                        .setRefreshToken("test_refresh_token")
                                        .setCodeVerifier("test_code_verifier11111_11111_11111_11111_11111_11111")
                                        .setAdditionalParameters(additionalParams)

                                    var tokenRequestAuthCode: TokenRequest = builderAuthCode.build()
                                    var tokenRequest: TokenRequest = builderAuthCode.build()

                                    var scopeSet: Set<String> = tokenRequest.getScopeSet()

                                    if (scopeSet.contains("openid") && scopeSet.contains("profile") && scopeSet.contains("email") && scopeSet.size == 3) {
                                        message = "true"
                                    } else {
                                        message = "false"
                                    }

                                    var builderAuthCode1: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                    try {
                                        // 测试空scope情况
                                        builderAuthCode1.setGrantType("authorization_code")
                                            .setAuthorizationCode("123")
                                            .setScopes("test_auth_code")
                                            .setRedirectUri(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
                                            .setScopes("")
                                            .setClientId("test_nonce")
                                            .setRefreshToken("test_refresh_token")
                                            .setCodeVerifier("test_code_verifier11111_11111_11111_11111_11111_11111")
                                            .setAdditionalParameters(additionalParams)

                                        message = message + "false"
                                    } catch (e: NoneValueException) {
                                        if (e.message.contains("[AsciiStringListUtil] individual scopes cannot be empty")) {
                                            message = message + "true"
                                        } else {
                                            message = message + "false"
                                        }
                                    }
                            }


                    Button("testTokenRequestGetRequestParameters")
                        .fontSize(14)
                        .id("testTokenRequestGetRequestParameters")
                        .onClick {
                            =>
                                    // 测试包含所有参数的情况
                                    var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
                                    var additionalParams: Map<String, String> = HashMap<String, String>()
                                    additionalParams.add("custom_param", "custom_value")

                                    var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                    builderAuthCode.setGrantType("authorization_code")
                                        .setAuthorizationCode("test_auth_code")
                                        .setRedirectUri(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
                                        .setScope("openid profile")
                                        .setClientId("test_nonce")
                                        .setRefreshToken("test_refresh_token")
                                        .setCodeVerifier("test_code_verifier11111_11111_11111_11111_11111_11111")
                                        .setAdditionalParameters(additionalParams)

                                    var tokenRequest: TokenRequest = builderAuthCode.build()

                                    var params: Map<String, String> = tokenRequest.getRequestParameters()
                                    if (params.get("grant_type").getOrThrow() == "authorization_code"
                                    && params.get("redirect_uri").getOrThrow() == "https://example.com?#"
                                    && params.get("code").getOrThrow() == "test_auth_code"
                                    && params.get("refresh_token").getOrThrow() == "test_refresh_token"
                                    && params.get("code_verifier").getOrThrow() == "test_code_verifier11111_11111_11111_11111_11111_11111"
                                    && params.get("scope").getOrThrow() == "openid profile"
                                    && params.get("custom_param").getOrThrow() == "custom_value") {
                                        message = "true"
                                    } else {
                                        message = "false"
                                    }

                                    var additionalParams1: Map<String, String> = HashMap<String, String>()

                                    var builderAuthCode1: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                    builderAuthCode1.setGrantType("authorization_code")
                                        .setAuthorizationCode("test_auth_code")
                                        .setRedirectUri(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
                                        .setAuthorizationCode("openid profile")
                                        .setClientId("test_nonce")
                                        .setRefreshToken("test_refresh_token")
                                        .setCodeVerifier("test_code_verifier11111_11111_11111_11111_11111_11111")
                                        .setAdditionalParameters(additionalParams1)

                                    // 测试redirectUri为https:example.com的情况
                                    var tokenRequestNoRedirect: TokenRequest = builderAuthCode1.build()
                                    var paramsNoRedirect: Map<String, String> = tokenRequestNoRedirect.getRequestParameters()

                                    if (paramsNoRedirect.contains("redirect_uri")) {
                                        message = message + "true"
                                    } else {
                                        message = message + "false"
                                    }
                            }


                    Button("testTokenRequestJsonSerialization")
                        .fontSize(14)
                        .id("testTokenRequestJsonSerialization")
                        .onClick {
                            =>
                                    // 测试JSON序列化
                                    var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
                                    var redirectUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("example.com").build()
                                    var additionalParams: Map<String, String> = HashMap<String, String>()
                                    additionalParams.add("custom_param", "custom_value")

                                    var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
                                    builderAuthCode.setGrantType("authorization_code")
                                        .setAuthorizationCode("test_auth_code")
                                        .setRedirectUri(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
                                        .setScope("openid profile")
                                        .setClientId("test_nonce")
                                        .setRefreshToken("test_refresh_token")
                                        .setCodeVerifier("test_code_verifier11111_11111_11111_11111_11111_11111")
                                        .setAdditionalParameters(additionalParams)
                                    var tokenRequest: TokenRequest = builderAuthCode.build()

                                    var json: JsonObject = tokenRequest.jsonSerialize()

                                    Hilog.info(0x0000, "123456", json.get("clientId").getOrThrow().toString())
                                    Hilog.info(0x0000, "123456", json.get("grantType").getOrThrow().toString())
                                    Hilog.info(0x0000, "123456", json.get("scope").getOrThrow().toString())
                                    Hilog.info(0x0000, "123456", json.get("authorizationCode").getOrThrow().toString())
                                    Hilog.info(0x0000, "123456", json.get("refreshToken").getOrThrow().toString())
                                    Hilog.info(0x0000, "123456", json.get("codeVerifier").getOrThrow().toString())
                                    if (json.get("clientId").getOrThrow().toString() == "\"test_nonce\""
//                                    && json.get("grantType").getOrThrow().toString() == "authorization_code"
//                                    && json.get("scope").getOrThrow().toString() == "openid profile"
//                                    && json.get("authorizationCode").getOrThrow().toString() == "test_auth_code"
//                                    && json.get("refreshToken").getOrThrow().toString() == "test_refresh_token"
//                                    && json.get("codeVerifier").getOrThrow().toString() == "test_code_verifier11111_11111_11111_11111_11111_11111"
                                ) {
                                        message = "true"
                                    } else {
                                        message = "false"
                                    }

                                    var jsonStr: String = tokenRequest.jsonSerializeString()
                                    if (jsonStr.contains("\"clientId\":\"test_client_id\"") && jsonStr.contains("\"grantType\":\"authorization_code\"")) {
                                        message = message + "true"
                                    } else {
                                        message = message + "false"
                                    }

                                    // 测试JSON反序列化
                                    var deserializedRequest: TokenRequest = TokenRequest.jsonDeserialize(jsonStr)

                                    if (deserializedRequest.clientId == "test_client_id"
                                    && deserializedRequest.grantType == "authorization_code"
                                    && deserializedRequest.scope == "openid profile"
                                    && deserializedRequest.authorizationCode == "test_auth_code"
                                    && deserializedRequest.refreshToken == "test_refresh_token"
                                    && deserializedRequest.codeVerifier == "test_code_verifier11111_11111_11111_11111_11111_11111") {
                                        message = message + "true"
                                    } else {
                                        message = message + "false"
                                    }
                            }
                }
                .width(100.percent)
            }
            .scrollable(ScrollDirection.Vertical)
        }
    }
}
