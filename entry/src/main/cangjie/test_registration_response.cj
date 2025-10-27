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
public class TestRegistrationResponse {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_RegistrationResponseConstructorAndProperties()
        test02_RegistrationResponseFromJson()
        test03_RegistrationResponseJsonSerialization()
        test04_RegistrationResponseJsonDeserialization()
        test05_RegistrationResponseHasClientSecretExpired()
        test06_RegistrationResponseBuilderConstructor()
        test07_RegistrationResponseBuilderSetMethods()
        test08_RegistrationResponseBuilderBuild()
        test09_RegistrationResponseBuilderFromResponseJsonString()
        test10_RegistrationResponseBuilderFromResponseJson()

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

    func test01_RegistrationResponseConstructorAndProperties(): Unit {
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

        testResultMap.add("test01_RegistrationResponseConstructorAndProperties_1", registrationResponse.request.toJsonString() == request.toJsonString())
        testResultMap.add("test01_RegistrationResponseConstructorAndProperties_2", registrationResponse.clientId == "test_client_id")
        testResultMap.add("test01_RegistrationResponseConstructorAndProperties_3", registrationResponse.clientIdIssuedAt == 1234567890)
        testResultMap.add("test01_RegistrationResponseConstructorAndProperties_4", registrationResponse.clientSecret == "test_client_secret")
        testResultMap.add("test01_RegistrationResponseConstructorAndProperties_5", registrationResponse.clientSecretExpiresAt == 9876543210)
        testResultMap.add("test01_RegistrationResponseConstructorAndProperties_6", registrationResponse.registrationAccessToken == "test_access_token")
        testResultMap.add("test01_RegistrationResponseConstructorAndProperties_7", registrationResponse.registrationClientUri.getOrThrow().toString() == "https://client.example.com?#")
        testResultMap.add("test01_RegistrationResponseConstructorAndProperties_8", registrationResponse.tokenEndpointAuthMethod == "client_secret_basic")
        testResultMap.add("test01_RegistrationResponseConstructorAndProperties_9", registrationResponse.additionalParameters.get("custom_param").getOrThrow() == "custom_value")
    }

    func test02_RegistrationResponseFromJson(): Unit {
        var request: RegistrationRequest = createMockRegistrationRequest()
        // 测试 fromJson(String) 方法异常情况
        try {
            var response: RegistrationResponse = RegistrationResponse.fromJson(request, "")
            testResultMap.add("test02_RegistrationResponseFromJson", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("jsonStr cannot be null or empty")) {
                testResultMap.add("test02_RegistrationResponseFromJson", true)
            } else {
            	testResultMap.add("test02_RegistrationResponseFromJson", false)
            }
        }
        // 测试正常的 fromJson 方法（需要完整的JSON结构）
        // 由于依赖复杂的JSON结构，这里只测试异常路径
    }

    func test03_RegistrationResponseJsonSerialization(): Unit {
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

        testResultMap.add("test03_RegistrationResponseJsonSerialization_1", jsonObject.containsKey("request"))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_2", jsonObject.containsKey("client_id"))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_3", jsonObject.containsKey("client_id_issued_at"))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_4", jsonObject.containsKey("client_secret"))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_5", jsonObject.containsKey("client_secret_expires_at"))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_6", jsonObject.containsKey("registration_access_token"))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_7", jsonObject.containsKey("registration_client_uri"))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_8", jsonObject.containsKey("token_endpoint_auth_method"))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_9", jsonObject.containsKey("additionalParameters"))

        // 测试 jsonSerializeString 方法
        var jsonString: String = registrationResponse.jsonSerializeString()

        testResultMap.add("test03_RegistrationResponseJsonSerialization_10", jsonString.contains("\"client_id\":\"test_client_id\""))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_11", jsonString.contains("\"client_secret\":\"test_client_secret\""))
        testResultMap.add("test03_RegistrationResponseJsonSerialization_12",  jsonString.contains("\"custom_param\":\"custom_value\""))
    }

    func test04_RegistrationResponseJsonDeserialization(): Unit {
        // 测试 jsonDeserialize(String) 方法异常情况
        try {
            var response: RegistrationResponse = RegistrationResponse.jsonDeserialize("")
            testResultMap.add("test04_RegistrationResponseJsonDeserialization_1", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("jsonStr cannot be null or empty")) {
                testResultMap.add("test04_RegistrationResponseJsonDeserialization_1", true)
            } else {
            	testResultMap.add("test04_RegistrationResponseJsonDeserialization_1", false)
            }
        }
        // 测试 jsonDeserialize(JsonObject) 方法异常情况 - 缺少 request 字段
        var jsonWithoutRequest: JsonObject = JsonObject()
        jsonWithoutRequest.put("client_id", JsonString("test_client_id"))
        try {
            var response: RegistrationResponse = RegistrationResponse.jsonDeserialize(jsonWithoutRequest)
            testResultMap.add("test04_RegistrationResponseJsonDeserialization_2", false)
        } catch (e: IllegalArgumentException) {
            if (e.message.contains("registration request not found in JSON")) {
                testResultMap.add("test04_RegistrationResponseJsonDeserialization_2", true)
            } else {
            	testResultMap.add("test04_RegistrationResponseJsonDeserialization_2", false)
            }
        }
        // 测试正常的 jsonDeserialize 方法（需要完整的JSON结构）
        // 由于依赖复杂的JSON结构和RegistrationRequest，这里只测试异常路径
    }

    func test05_RegistrationResponseHasClientSecretExpired(): Unit {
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

        testResultMap.add("test05_RegistrationResponseHasClientSecretExpired_1", response1.hasClientSecretExpired() == false)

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

        testResultMap.add("test05_RegistrationResponseHasClientSecretExpired_2", response2.hasClientSecretExpired())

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

        testResultMap.add("test05_RegistrationResponseHasClientSecretExpired_3", response3.hasClientSecretExpired() == false)
    }

    func test06_RegistrationResponseBuilderConstructor(): Unit {
        // 测试正常构造
        var request: RegistrationRequest = createMockRegistrationRequest()
        var builder: RegistrationResponse = RegistrationResponse_Builder(request).build()

        testResultMap.add("test06_RegistrationResponseBuilderConstructor", builder.request.toJsonString() == request.toJsonString())
    }

    func test07_RegistrationResponseBuilderSetMethods(): Unit {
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
            testResultMap.add("test07_RegistrationResponseBuilderSetMethods", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("client ID cannot be null or empty")) {
                testResultMap.add("test07_RegistrationResponseBuilderSetMethods", true)
            } else {
            	testResultMap.add("test07_RegistrationResponseBuilderSetMethods", false)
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

    func test08_RegistrationResponseBuilderBuild(): Unit {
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

        testResultMap.add("test08_RegistrationResponseBuilderBuild_1", registrationResponse.request.toJsonString() == request.toJsonString())
        testResultMap.add("test08_RegistrationResponseBuilderBuild_2", registrationResponse.clientId == "test_client_id")
        testResultMap.add("test08_RegistrationResponseBuilderBuild_3", registrationResponse.clientIdIssuedAt == 1234567890)
        testResultMap.add("test08_RegistrationResponseBuilderBuild_4", registrationResponse.clientSecret == "test_client_secret")
        testResultMap.add("test08_RegistrationResponseBuilderBuild_5", registrationResponse.clientSecretExpiresAt == 9876543210)
        testResultMap.add("test08_RegistrationResponseBuilderBuild_6", registrationResponse.registrationAccessToken == "test_access_token")
        testResultMap.add("test08_RegistrationResponseBuilderBuild_7", registrationResponse.tokenEndpointAuthMethod == "client_secret_basic")
        testResultMap.add("test08_RegistrationResponseBuilderBuild_8", registrationResponse.additionalParameters.get("custom_param").getOrThrow() == "custom_value")
    }

    func test09_RegistrationResponseBuilderFromResponseJsonString(): Unit {
        // 测试 fromResponseJsonString 方法异常情况
        var request: RegistrationRequest = createMockRegistrationRequest()
        var builder: RegistrationResponse_Builder = RegistrationResponse_Builder(request)

        try {
            builder.fromResponseJsonString("")
            testResultMap.add("test09_RegistrationResponseBuilderFromResponseJsonString", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("json cannot be null or empty")) {
                testResultMap.add("test09_RegistrationResponseBuilderFromResponseJsonString", true)
            } else {
            	testResultMap.add("test09_RegistrationResponseBuilderFromResponseJsonString", false)
            }
        }

        // 测试正常的 fromResponseJsonString 方法（需要完整的JSON结构）
        // 由于依赖复杂的JSON结构，这里只测试异常路径
    }

    func test10_RegistrationResponseBuilderFromResponseJson(): Unit {
        var request: RegistrationRequest = createMockRegistrationRequest1()
        var builder: RegistrationResponse_Builder = RegistrationResponse_Builder(request)
        // 测试缺少 client_secret_expires_at 字段的异常情况
        var jsonWithoutExpiresAt: JsonObject = JsonObject()
        jsonWithoutExpiresAt.put("client_id", JsonString("test_client_id"))
        jsonWithoutExpiresAt.put("client_secret", JsonString("test_client_secret"))
        // 故意不添加 PARAM_CLIENT_SECRET_EXPIRES_AT
        try {
            builder.fromResponseJson(jsonWithoutExpiresAt)
            testResultMap.add("test10_RegistrationResponseBuilderFromResponseJson_1", false)
        } catch (e: IllegalArgumentException) {
            if (e.message.contains("Missing mandatory registration field: client_secret_expires_at")) {
                testResultMap.add("test10_RegistrationResponseBuilderFromResponseJson_1", true)
            } else {
            	testResultMap.add("test10_RegistrationResponseBuilderFromResponseJson_1", false)
            }
        }
        // 测试缺少 registration_access_token 或 registration_client_uri 字段的异常情况
        var jsonWithAccessTokenOnly: JsonObject = JsonObject()
        jsonWithAccessTokenOnly.put("client_id", JsonString("test_client_id"))
        jsonWithAccessTokenOnly.put("registration_access_token", JsonString("test_access_token"))
        // 故意不添加 PARAM_REGISTRATION_CLIENT_URI
        try {
            builder.fromResponseJson(jsonWithAccessTokenOnly)
            testResultMap.add("test10_RegistrationResponseBuilderFromResponseJson_2", false)
        } catch (e: IllegalArgumentException) {
            if (e.message.contains("Missing mandatory registration field: registration_client_uri")) {
                testResultMap.add("test10_RegistrationResponseBuilderFromResponseJson_2", true)
            } else {
            	testResultMap.add("test10_RegistrationResponseBuilderFromResponseJson_2", false)
            }
        }
        var jsonWithClientUriOnly: JsonObject = JsonObject()
        jsonWithClientUriOnly.put("client_id", JsonString("test_client_id"))
        jsonWithClientUriOnly.put("registration_client_uri", JsonString("https://client.example.com"))
        // 故意不添加 PARAM_REGISTRATION_ACCESS_TOKEN
        try {
            builder.fromResponseJson(jsonWithClientUriOnly)
            testResultMap.add("test10_RegistrationResponseBuilderFromResponseJson_3", false)
        } catch (e: IllegalArgumentException) {
            if (e.message.contains("Missing mandatory registration field: registration_access_token")) {
                testResultMap.add("test10_RegistrationResponseBuilderFromResponseJson_3", true)
            } else {
            	testResultMap.add("test10_RegistrationResponseBuilderFromResponseJson_3", false)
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