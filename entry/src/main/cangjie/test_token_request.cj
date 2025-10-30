/**
 * Created on 2025/10/23
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import std.collection.*
import stdx.encoding.json.*
import ohos.hilog.Hilog

import appauth.*

@Entry
@Component
public class TestTokenRequest {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_TokenRequestBuilderCreation()
        test02_TokenRequestBuilderSetMethods()
        test03_TokenRequestBuilderBuild()
        test04_TokenRequestGetScopeSet()
        test05_TokenRequestGetRequestParameters()
        test06_TokenRequestJsonSerialization()

        testEndfunc()
    }

    // 用例执行完成后处理返回值
    func testEndfunc(): Unit {
        // 把testResultArray处理成json格式
        var tmpMap = HashMap<String, JsonValue>()
        var keys = testResultMap.keys()
        for (key in keys) {
        	tmpMap.add(key, JsonBool(testResultMap.get(key).getOrThrow()))
        }
        testResultString = JsonObject(tmpMap).toString()
        Hilog.error(777, "TestUI", "testResultString ------------> ${testResultString}")
    }

    func build() {
        Column {
            Button("全部测试")
                .fontSize(20).width(100.percent).margin(2)
                .id("testStart")
                .onClick {
                    =>
                        spawn {
        	                testMainFunc()
                        }
                }

            Button("单独测试")
                .fontSize(20).width(100.percent).margin(2)
                .onClick {
                    =>
                        test03_TokenRequestBuilderBuild()
                }

            Scroll() {
                Text(testResultString).id("testResultString").width(100.percent).fontSize(10)
            }
        }.width(100.percent).height(100.percent)
    }

    func test01_TokenRequestBuilderCreation(): Unit {
        // 测试正常创建
        var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
        var builder: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
        // 测试clientId为空的情况
        try {
            var builderEmptyClient: TokenRequest_Builder = TokenRequest_Builder(config, "")
            testResultMap.add("test01_TokenRequestBuilderCreation", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("clientId cannot be empty")) {
                testResultMap.add("test01_TokenRequestBuilderCreation", true)
            } else {
            	testResultMap.add("test01_TokenRequestBuilderCreation", false)
            }
        }
    }

    func test02_TokenRequestBuilderSetMethods(): Unit {
        var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
        var builder: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
        builder.setClientId("new_client_id")
        // 测试setClientId空值异常
        try {
            builder.setClientId("")
            testResultMap.add("test02_TokenRequestBuilderSetMethods_1", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("clientId cannot be empty")) {
                testResultMap.add("test02_TokenRequestBuilderSetMethods_1", true)
            } else {
            	testResultMap.add("test02_TokenRequestBuilderSetMethods_1", false)
            }
        }

        builder.setGrantType("authorization_code")
        // 测试setGrantType空值异常
        try {
            builder.setGrantType("")
            testResultMap.add("test02_TokenRequestBuilderSetMethods_2", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("grantType cannot be empty")) {
                testResultMap.add("test02_TokenRequestBuilderSetMethods_2", true)
            } else {
            	testResultMap.add("test02_TokenRequestBuilderSetMethods_2", false)
            }
        }

        // 测试setAuthorizationCode方法
        builder.setAuthorizationCode("test_auth_code")
        // 测试setAuthorizationCode空值异常
        try {
            builder.setAuthorizationCode("")
            testResultMap.add("test02_TokenRequestBuilderSetMethods_3", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("authorizationCode cannot be empty")) {
                testResultMap.add("test02_TokenRequestBuilderSetMethods_3", true)
            } else {
            	testResultMap.add("test02_TokenRequestBuilderSetMethods_3", false)
            }
        }

        // 测试setRefreshToken方法
        builder.setRefreshToken("test_refresh_token")
        // 测试setRefreshToken空值异常
        try {
            builder.setRefreshToken("")
            testResultMap.add("test02_TokenRequestBuilderSetMethods_4", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("refreshToken cannot be empty")) {
                testResultMap.add("test02_TokenRequestBuilderSetMethods_4", true)
            } else {
            	testResultMap.add("test02_TokenRequestBuilderSetMethods_4", false)
            }
        }

        // 测试setScope和setScopes方法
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

        var result = (builder.build().getRequestParameters() as HashMap<String, String>).getOrThrow()

        testResultMap.add("test02_TokenRequestBuilderSetMethods_5", result.get(TokenRequest.PARAM_GRANT_TYPE).getOrThrow() == "authorization_code")
        testResultMap.add("test02_TokenRequestBuilderSetMethods_6", result.get(TokenRequest.PARAM_CODE).getOrThrow() == "test_auth_code")
        testResultMap.add("test02_TokenRequestBuilderSetMethods_7", result.get(TokenRequest.PARAM_REFRESH_TOKEN).getOrThrow() == "test_refresh_token")
        testResultMap.add("test02_TokenRequestBuilderSetMethods_8", result.get(TokenRequest.PARAM_CODE_VERIFIER).getOrThrow() == "test_code_verifier11111_11111_11111_11111_11111_11111")
        testResultMap.add("test02_TokenRequestBuilderSetMethods_9", result.get(TokenRequest.PARAM_SCOPE).getOrThrow() == "openid profile email")
    }

    func test03_TokenRequestBuilderBuild(): Unit {
        var config: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
        // 测试authorization_code类型的构建
        var builderAuthCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
        builderAuthCode.setGrantType("authorization_code")
            .setAuthorizationCode("test_auth_code")
            .setRedirectUri(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
        var tokenRequestAuthCode: TokenRequest = builderAuthCode.build()

        testResultMap.add("test03_TokenRequestBuilderBuild_1", tokenRequestAuthCode.grantType == "authorization_code")
        testResultMap.add("test03_TokenRequestBuilderBuild_2", tokenRequestAuthCode.authorizationCode == "test_auth_code")

        // 测试refresh_token类型的构建
        var builderRefresh: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
        builderRefresh.setGrantType("refresh_token")
            .setRefreshToken("test_refresh_token")
        var tokenRequestRefresh: TokenRequest = builderRefresh.build()

        testResultMap.add("test03_TokenRequestBuilderBuild_3", tokenRequestRefresh.grantType == "refresh_token")
        testResultMap.add("test03_TokenRequestBuilderBuild_4", tokenRequestRefresh.refreshToken == "test_refresh_token")

        // 测试推断grantType的情况
        var builderInfer: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
        builderInfer.setAuthorizationCode("test_auth_code")
            .setRedirectUri(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
        var tokenRequestInfer: TokenRequest = builderInfer.build()

        testResultMap.add("test03_TokenRequestBuilderBuild_5", tokenRequestInfer.grantType == GrantTypeValues.AUTHORIZATION_CODE)

        // 测试缺少authorization code的异常情况
        var builderMissingCode: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
        builderMissingCode.setGrantType(GrantTypeValues.AUTHORIZATION_CODE)
        try {
            builderMissingCode.build()
            testResultMap.add("test03_TokenRequestBuilderBuild_6", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("authorization code must be specified")) {
                testResultMap.add("test03_TokenRequestBuilderBuild_6", true)
            } else {
            	testResultMap.add("test03_TokenRequestBuilderBuild_6", false)
            }
        }

        // 测试缺少refresh token的异常情况
        var builderMissingRefresh: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
        builderMissingRefresh.setGrantType(GrantTypeValues.REFRESH_TOKEN)
        try {
            builderMissingRefresh.build()
            testResultMap.add("test03_TokenRequestBuilderBuild_7", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("refresh token must be specified")) {
                testResultMap.add("test03_TokenRequestBuilderBuild_7", true)
            } else {
            	testResultMap.add("test03_TokenRequestBuilderBuild_7", false)
            }
        }

        // 测试缺少redirectUri的异常情况
        var builderMissingRedirect: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
        builderMissingRedirect.setGrantType(GrantTypeValues.AUTHORIZATION_CODE).setAuthorizationCode("test_auth_code")
        try {
            builderMissingRedirect.build()
            testResultMap.add("test03_TokenRequestBuilderBuild_8", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("no redirect URI specified")) {
                testResultMap.add("test03_TokenRequestBuilderBuild_8", true)
            } else {
            	testResultMap.add("test03_TokenRequestBuilderBuild_8", false)
            }
        }

        // 测试无法推断grantType的异常情况
        var uri: AuthUri = Uri_Builder().setScheme("123").build()
        var builderNoGrant: TokenRequest_Builder = TokenRequest_Builder(config, "test_client_id")
        try {
            builderNoGrant.build()
            testResultMap.add("test03_TokenRequestBuilderBuild_9", false)
        } catch (e: IllegalStateException) {
            if (e.message.contains("grant type not specified and cannot be inferred")) {
                testResultMap.add("test03_TokenRequestBuilderBuild_9", true)
            } else {
            	testResultMap.add("test03_TokenRequestBuilderBuild_9", false)
            }
        }
    }

    func test04_TokenRequestGetScopeSet(): Unit {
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

        testResultMap.add("test04_TokenRequestGetScopeSet_1", scopeSet.contains("openid"))
        testResultMap.add("test04_TokenRequestGetScopeSet_2", scopeSet.contains("profile"))
        testResultMap.add("test04_TokenRequestGetScopeSet_3", scopeSet.contains("email"))
        testResultMap.add("test04_TokenRequestGetScopeSet_4", scopeSet.size == 3)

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

            testResultMap.add("test04_TokenRequestGetScopeSet_5", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("[AsciiStringListUtil] individual scopes cannot be empty")) {
                testResultMap.add("test04_TokenRequestGetScopeSet_5", true)
            } else {
                testResultMap.add("test04_TokenRequestGetScopeSet_5", false)
            }
        }
    }

    func test05_TokenRequestGetRequestParameters(): Unit {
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

        testResultMap.add("test05_TokenRequestGetRequestParameters_1", params.get("grant_type").getOrThrow() == "authorization_code")
        testResultMap.add("test05_TokenRequestGetRequestParameters_2", params.get("redirect_uri").getOrThrow() == "https://example.com")
        testResultMap.add("test05_TokenRequestGetRequestParameters_3", params.get("code").getOrThrow() == "test_auth_code")
        testResultMap.add("test05_TokenRequestGetRequestParameters_4", params.get("refresh_token").getOrThrow() == "test_refresh_token")
        testResultMap.add("test05_TokenRequestGetRequestParameters_5", params.get("code_verifier").getOrThrow() == "test_code_verifier11111_11111_11111_11111_11111_11111")
        testResultMap.add("test05_TokenRequestGetRequestParameters_6", params.get("scope").getOrThrow() == "openid profile")
        testResultMap.add("test05_TokenRequestGetRequestParameters_7", params.get("custom_param").getOrThrow() == "custom_value")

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

        testResultMap.add("test05_TokenRequestGetRequestParameters_8", paramsNoRedirect.contains("redirect_uri"))
    }

    func test06_TokenRequestJsonSerialization(): Unit {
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
            .setNonce("test_nonce")
            .setRefreshToken("test_refresh_token")
            .setCodeVerifier("test_code_verifier11111_11111_11111_11111_11111_11111")
            .setAdditionalParameters(additionalParams)
        var tokenRequest: TokenRequest = builderAuthCode.build()
        var json: JsonObject = tokenRequest.jsonSerialize()

        testResultMap.add("test06_TokenRequestJsonSerialization_1", json.get("clientId").getOrThrow().toString() == "\"test_client_id\"")
        testResultMap.add("test06_TokenRequestJsonSerialization_2", json.get("grantType").getOrThrow().toString() == "\"authorization_code\"")
        testResultMap.add("test06_TokenRequestJsonSerialization_3", json.get("scope").getOrThrow().toString() == "\"openid profile\"")
        testResultMap.add("test06_TokenRequestJsonSerialization_4", json.get("authorizationCode").getOrThrow().toString() == "\"test_auth_code\"")
        testResultMap.add("test06_TokenRequestJsonSerialization_5", json.get("refreshToken").getOrThrow().toString() == "\"test_refresh_token\"")
        testResultMap.add("test06_TokenRequestJsonSerialization_6", json.get("codeVerifier").getOrThrow().toString() == "\"test_code_verifier11111_11111_11111_11111_11111_11111\"")

        var jsonStr: String = tokenRequest.jsonSerializeString()
        testResultMap.add("test06_TokenRequestJsonSerialization_7", jsonStr.contains("\"clientId\":\"test_client_id\""))
        testResultMap.add("test06_TokenRequestJsonSerialization_8", jsonStr.contains("\"grantType\":\"authorization_code\""))

        var deserializedRequest: TokenRequest = TokenRequest.jsonDeserialize(jsonStr)
        testResultMap.add("test06_TokenRequestJsonSerialization_9", deserializedRequest.clientId == "test_client_id")
        testResultMap.add("test06_TokenRequestJsonSerialization_10", deserializedRequest.grantType == "authorization_code")
        testResultMap.add("test06_TokenRequestJsonSerialization_11", deserializedRequest.scope == "openid profile")
        testResultMap.add("test06_TokenRequestJsonSerialization_12", deserializedRequest.authorizationCode == "test_auth_code")
        testResultMap.add("test06_TokenRequestJsonSerialization_13", deserializedRequest.refreshToken == "test_refresh_token")
        testResultMap.add("test06_TokenRequestJsonSerialization_14", deserializedRequest.codeVerifier == "test_code_verifier11111_11111_11111_11111_11111_11111")
    }
}