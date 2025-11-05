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
import ohos.system_date_time.SystemDateTime

@Entry
@Component
public class TestTokenResponse {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_TokenResponseGetScopeSet()
        test02_TokenResponseBuilderSetMethods()
        test03_TokenResponseJsonSerialization()
        test04_TokenResponseBuilderSetMethods()
        test05_TokenResponseBuilderBuild()
        test06_TokenResponseBuilderSetAdditionalParameters()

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

                }

            Scroll() {
                Text(testResultString).id("testResultString").width(100.percent).fontSize(10)
            }
        }.width(100.percent).height(100.percent)
    }

    func test01_TokenResponseGetScopeSet(): Unit {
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

        testResultMap.add("test01_TokenResponseGetScopeSet_1", scopeSet.contains("openid"))
        testResultMap.add("test01_TokenResponseGetScopeSet_2", scopeSet.contains("profile"))
        testResultMap.add("test01_TokenResponseGetScopeSet_3", scopeSet.contains("email"))
        testResultMap.add("test01_TokenResponseGetScopeSet_4", scopeSet.size == 3)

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

        testResultMap.add("test01_TokenResponseGetScopeSet_5", emptyScopeSet.size == 0)
    }

    func test02_TokenResponseBuilderSetMethods(): Unit {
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
            testResultMap.add("test02_TokenResponseBuilderSetMethods_", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("token type must not be empty if defined")) {
                testResultMap.add("test02_TokenResponseBuilderSetMethods_", true)
            } else {
            	testResultMap.add("test02_TokenResponseBuilderSetMethods_", false)
            }
        }
        // 测试setAccessToken方法
        builder.setAccessToken("test_access_token")
        // 测试setAccessToken空值异常
        try {
            builder.setAccessToken("")
            testResultMap.add("test02_TokenResponseBuilderSetMethods_1", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("access token cannot be empty if specified")) {
                testResultMap.add("test02_TokenResponseBuilderSetMethods_1", true)
            } else {
            	testResultMap.add("test02_TokenResponseBuilderSetMethods_1", false)
            }
        }
        // 测试setIdToken方法
        builder.setIdToken("test_id_token")
        // 测试setIdToken空值异常
        try {
            builder.setIdToken("")
            testResultMap.add("test02_TokenResponseBuilderSetMethods_2", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("id token must not be empty if defined")) {
                testResultMap.add("test02_TokenResponseBuilderSetMethods_2", true)
            } else {
            	testResultMap.add("test02_TokenResponseBuilderSetMethods_2", false)
            }
        }
        // 测试setRefreshToken方法
        builder.setRefreshToken("test_refresh_token")
        // 测试setRefreshToken空值异常
        try {
            builder.setRefreshToken("")
            testResultMap.add("test02_TokenResponseBuilderSetMethods_3", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("refresh token must not be empty if defined")) {
                testResultMap.add("test02_TokenResponseBuilderSetMethods_3", true)
            } else {
            	testResultMap.add("test02_TokenResponseBuilderSetMethods_3", false)
            }
        }
        // 测试setScope和setScopes方法
        builder.setScope("openid profile email")
        // 测试setAccessTokenExpirationTime方法
        builder.setAccessTokenExpirationTime(1234567890)
        // 测试setAccessTokenExpiresIn方法
        var currentTime: Int64 = SystemDateTime.getTime()
        builder.setAccessTokenExpiresIn(3600) // 1小时后过期
        builder.setAccessTokenExpirationTime(60)

        var result = builder.build().jsonSerialize()

        testResultMap.add("test02_TokenResponseBuilderSetMethods_4", result.get(TokenResponse.KEY_EXPIRES_AT).getOrThrow().asInt().getValue() == 60)
        testResultMap.add("test02_TokenResponseBuilderSetMethods_5", result.get(TokenResponse.KEY_SCOPE).getOrThrow().asString().getValue() == "openid profile email")
    }

    func test03_TokenResponseJsonSerialization(): Unit {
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
            .setAccessTokenExpirationTime(123)
            .build()
        var json: JsonObject = tokenResponse.jsonSerialize()
        testResultMap.add("test03_TokenResponseJsonSerialization_1", json.get("token_type").getOrThrow().asString().getValue() == "Bearer")
        testResultMap.add("test03_TokenResponseJsonSerialization_2", json.get("access_token").getOrThrow().asString().getValue() == "test_access_token")
        testResultMap.add("test03_TokenResponseJsonSerialization_3", json.get("expires_at").getOrThrow().asInt().getValue() == 123)
        testResultMap.add("test03_TokenResponseJsonSerialization_4", json.get("id_token").getOrThrow().asString().getValue() == "test_id_token")
        testResultMap.add("test03_TokenResponseJsonSerialization_5", json.get("refresh_token").getOrThrow().asString().getValue() == "test_refresh_token")
        testResultMap.add("test03_TokenResponseJsonSerialization_6", json.get("scope").getOrThrow().asString().getValue() == "openid profile")

        var jsonStr: String = tokenResponse.jsonSerializeString()

        testResultMap.add("test03_TokenResponseJsonSerialization_7", jsonStr.contains("\"token_type\":\"Bearer\""))
        testResultMap.add("test03_TokenResponseJsonSerialization_8", jsonStr.contains("\"access_token\":\"test_access_token\""))

        // 测试JSON反序列化 (字符串形式)
        var deserializedResponse: TokenResponse = TokenResponse.jsonDeserialize(jsonStr)

        try {
            var deserializedResponse: TokenResponse = TokenResponse.jsonDeserialize("")
            testResultMap.add("test03_TokenResponseJsonSerialization_9", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("jsonStr cannot be null or empty")) {
                testResultMap.add("test03_TokenResponseJsonSerialization_9", true)
            } else {
            	testResultMap.add("test03_TokenResponseJsonSerialization_9", false)
            }
        }
        // 测试缺少request的JSON反序列化
        var jsonWithoutRequest: JsonObject = JsonObject()
        jsonWithoutRequest.put("token_type", JsonString("Bearer"))
        try {
            var deserializedResponse: TokenResponse = TokenResponse.jsonDeserialize(jsonWithoutRequest)
            testResultMap.add("test03_TokenResponseJsonSerialization_10", false)
        } catch (e: IllegalArgumentException) {
            if (e.message.contains("token request not provided and not found in JSON")) {
                testResultMap.add("test03_TokenResponseJsonSerialization_10", true)
            } else {
            	testResultMap.add("test03_TokenResponseJsonSerialization_10", false)
            }
        }
    }

    func test04_TokenResponseBuilderSetMethods(): Unit {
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

        testResultMap.add("test04_TokenResponseBuilderSetMethods_1", tokenResponse.tokenType == "Bearer")
        testResultMap.add("test04_TokenResponseBuilderSetMethods_2", tokenResponse.accessToken == "test_access_token")
        testResultMap.add("test04_TokenResponseBuilderSetMethods_3", tokenResponse.idToken == "test_id_token")
        testResultMap.add("test04_TokenResponseBuilderSetMethods_4", tokenResponse.refreshToken == "test_refresh_token")
        testResultMap.add("test04_TokenResponseBuilderSetMethods_5", tokenResponse.scope == "openid profile")
    }

    func test05_TokenResponseBuilderBuild(): Unit {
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

        testResultMap.add("test05_TokenResponseBuilderBuild_1", tokenResponse.tokenType == "Bearer")
        testResultMap.add("test05_TokenResponseBuilderBuild_2", tokenResponse.accessToken == "test_access_token")
        testResultMap.add("test05_TokenResponseBuilderBuild_3", tokenResponse.accessTokenExpirationTime == 1234567890)
        testResultMap.add("test05_TokenResponseBuilderBuild_4", tokenResponse.idToken == "test_id_token")
        testResultMap.add("test05_TokenResponseBuilderBuild_5", tokenResponse.refreshToken == "test_refresh_token")
        testResultMap.add("test05_TokenResponseBuilderBuild_6", tokenResponse.scope == "openid profile email")
        testResultMap.add("test05_TokenResponseBuilderBuild_7", tokenResponse.additionalParameters.get("custom_param").getOrThrow() == "custom_value")
        testResultMap.add("test05_TokenResponseBuilderBuild_8", tokenResponse.request.clientId == request.clientId)
    }

    func test06_TokenResponseBuilderSetAdditionalParameters(): Unit {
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

        testResultMap.add("test06_TokenResponseBuilderSetAdditionalParameters_1", tokenResponse.additionalParameters.get("param1").getOrThrow() == "value1")
        testResultMap.add("test06_TokenResponseBuilderSetAdditionalParameters_2", tokenResponse.additionalParameters.get("param2").getOrThrow() == "value2")
    }
}