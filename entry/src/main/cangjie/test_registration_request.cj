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
public class TestRegistrationRequest {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_RegistrationRequestConstants()
        test02_RegistrationRequestConstructorAndProperties()
        test03_RegistrationRequestJsonSerialization()
        test04_RegistrationRequestJsonDeserialization()
        test05_RegistrationRequestBuilderConstructor()
        test06_RegistrationRequestBuilderSetMethods()
        test07_RegistrationRequestBuilderBuild()
        test08_RegistrationRequestBuilderEdgeCases()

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
                        test03_RegistrationRequestJsonSerialization()
                }

            Scroll() {
                Text(testResultString).id("testResultString").width(100.percent).fontSize(10)
            }
        }.width(100.percent).height(100.percent)
    }

    func test01_RegistrationRequestConstants(): Unit {
        testResultMap.add("test01_RegistrationRequestConstants_1", RegistrationRequest.APPLICATION_TYPE_NATIVE == "native")
        testResultMap.add("test01_RegistrationRequestConstants_2", RegistrationRequest.SUBJECT_TYPE_PAIRWISE == "pairwise")
        testResultMap.add("test01_RegistrationRequestConstants_3", RegistrationRequest.SUBJECT_TYPE_PUBLIC == "public")
    }

    func test02_RegistrationRequestConstructorAndProperties(): Unit {
        // 创建测试数据
        var configuration: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
        var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
        redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
        var responseTypes: ArrayList<String> = ArrayList<String>()
        responseTypes.add("code")
        responseTypes.add("token")
        var grantTypes: ArrayList<String> = ArrayList<String>()
        grantTypes.add("authorization_code")
        grantTypes.add("refresh_token")
        var jwksUri: Option<AuthUri> = Uri_Builder().setScheme("https").decodedAuthority("jwks.example.com").build()
        var jwks: JsonObject = JsonObject()
        var al: ArrayList<JsonValue> = ArrayList<JsonValue>()
        al.add(JsonValue.fromStr(JsonString("key1").toJsonString()))
        al.add(JsonValue.fromStr(JsonString("key2").toJsonString()))
        al.toArray()
        jwks.put("keys", JsonArray(al.toArray()))
        var additionalParameters: Map<String, String> = HashMap<String, String>()
        additionalParameters.add("custom_param", "custom_value")
        // 测试构造函数
        var registrationRequest: RegistrationRequest = RegistrationRequest_Builder(configuration, redirectUris)
            .setResponseTypeValues(responseTypes)
            .setGrantTypeValues(grantTypes)
            .setSubjectType("pairwise")
            .setJwksUri(jwksUri.getOrThrow())
            .setJwks(jwks)
            .setTokenEndpointAuthenticationMethod("client_secret_basic")
            .setAdditionalParameters(additionalParameters)
            .build()

        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_1", registrationRequest.configuration.toJsonString() == configuration.toJsonString())
        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_2", registrationRequest.redirectUris.size == redirectUris.size)
        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_3", registrationRequest.responseTypes == responseTypes)
        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_4", registrationRequest.grantTypes == grantTypes)
        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_5", registrationRequest.subjectType == "pairwise")
        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_6", registrationRequest.jwksUri.getOrThrow().toString() == jwksUri.getOrThrow().toString())
        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_7", registrationRequest.jwks.toString() == jwks.toString())
        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_8", registrationRequest.tokenEndpointAuthenticationMethod == "client_secret_basic")
        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_9", registrationRequest.additionalParameters.size == additionalParameters.size)
        testResultMap.add("test02_RegistrationRequestConstructorAndProperties_10", registrationRequest.applicationType == "native")
    }

    func test03_RegistrationRequestJsonSerialization(): Unit {
        // 创建测试数据
        var configuration: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
        var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
        redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
        var responseTypes: ArrayList<String> = ArrayList<String>()
        responseTypes.add("code")
        var grantTypes: ArrayList<String> = ArrayList<String>()
        grantTypes.add("authorization_code")
        var jwks: JsonObject = JsonObject()
        jwks.put("key", JsonString("value"))
        var additionalParameters: Map<String, String> = HashMap<String, String>()
        additionalParameters.add("custom_param", "custom_value")
        // 测试构造函数
        var registrationRequest: RegistrationRequest = RegistrationRequest_Builder(configuration, redirectUris)
            .setResponseTypeValues(responseTypes)
            .setGrantTypeValues(grantTypes)
            .setSubjectType("public")
            .setJwksUri(Uri_Builder().build())
            .setJwks(jwks)
            .setTokenEndpointAuthenticationMethod("client_secret_basic")
            .setAdditionalParameters(additionalParameters)
            .build()
        // 测试 toJsonString 方法
        var jsonString: String = registrationRequest.toJsonString()

        testResultMap.add("test03_RegistrationRequestJsonSerialization_1", jsonString.contains("\"custom_param\":\"custom_value\""))

        // 测试 jsonSerialize 方法
        var jsonObject: JsonObject = registrationRequest.jsonSerialize()

        testResultMap.add("test03_RegistrationRequestJsonSerialization_2", jsonObject.containsKey("configuration"))
        testResultMap.add("test03_RegistrationRequestJsonSerialization_3", jsonObject.containsKey("additionalParameters"))

        // 测试 jsonSerializeString 方法
        var jsonString2: String = registrationRequest.jsonSerializeString()

        testResultMap.add("test03_RegistrationRequestJsonSerialization_4", jsonString2.contains("\"application_type\":\"native\""))
        testResultMap.add("test03_RegistrationRequestJsonSerialization_5", jsonString2.contains("\"subject_type\":\"public\""))

        // 测试 jsonSerializeParams 方法
        var paramsJson: JsonObject = registrationRequest.jsonSerializeParams()

        testResultMap.add("test03_RegistrationRequestJsonSerialization_6", paramsJson.containsKey("redirect_uris"))
        testResultMap.add("test03_RegistrationRequestJsonSerialization_7", paramsJson.containsKey("application_type"))
        testResultMap.add("test03_RegistrationRequestJsonSerialization_8", paramsJson.containsKey("response_types"))
        testResultMap.add("test03_RegistrationRequestJsonSerialization_9", paramsJson.containsKey("grant_types"))
        testResultMap.add("test03_RegistrationRequestJsonSerialization_10", paramsJson.containsKey("subject_type"))
        testResultMap.add("test03_RegistrationRequestJsonSerialization_11", paramsJson.containsKey("jwks"))
        testResultMap.add("test03_RegistrationRequestJsonSerialization_12", paramsJson.containsKey("token_endpoint_auth_method"))
    }

    func test04_RegistrationRequestJsonDeserialization(): Unit {
        // 测试 jsonDeserialize(String) 方法异常情况
        try {
            var registrationRequest: RegistrationRequest = RegistrationRequest.jsonDeserialize("")
            testResultMap.add("test04_RegistrationRequestJsonDeserialization", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("jsonStr must not be empty or null")) {
                testResultMap.add("test04_RegistrationRequestJsonDeserialization", true)
            } else {
            	testResultMap.add("test04_RegistrationRequestJsonDeserialization", false)
            }
        }
    }

    func test05_RegistrationRequestBuilderConstructor(): Unit {
        // 测试正常构造
        var configuration: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
        var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
        redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
        var builder: RegistrationRequest_Builder = RegistrationRequest_Builder(configuration, redirectUris)

        // 测试空 redirectUris 异常
        try {
            var emptyRedirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
            var builder2: RegistrationRequest_Builder = RegistrationRequest_Builder(configuration, emptyRedirectUris)
            testResultMap.add("test05_RegistrationRequestBuilderConstructor", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("redirectUriValues cannot be null")) {
                testResultMap.add("test05_RegistrationRequestBuilderConstructor", true)
            } else {
            	testResultMap.add("test05_RegistrationRequestBuilderConstructor", false)
            }
        }
    }

    func test06_RegistrationRequestBuilderSetMethods(): Unit {
        var configuration: AuthorizationServiceConfiguration = createMockAuthorizationServiceConfiguration()
        var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
        redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
        var builder: RegistrationRequest_Builder = RegistrationRequest_Builder(configuration, redirectUris)
        // 测试 setConfiguration 方法
        var newConfiguration: AuthorizationServiceConfiguration = createMockAuthorizationServiceConfiguration()
        builder.setConfiguration(newConfiguration)
        // 测试 name 方法（重设 redirectUris）
        var newRedirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
        newRedirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("new.example.com").build())
        builder.name(newRedirectUris)
        // 测试空 redirectUris 异常
        try {
            var emptyRedirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
            builder.name(emptyRedirectUris)
            testResultMap.add("test06_RegistrationRequestBuilderSetMethods_1", false)
        } catch (e: NoneValueException) {
            if (e.message.contains("redirectUriValues cannot be null")) {
               testResultMap.add("test06_RegistrationRequestBuilderSetMethods_1", true)
            } else {
            	testResultMap.add("test06_RegistrationRequestBuilderSetMethods_1", false)
            }
        }
        // 测试 setResponseTypeValues 方法
        var responseTypes: ArrayList<String> = ArrayList<String>()
        responseTypes.add("code")
        responseTypes.add("token")
        builder.setResponseTypeValues(responseTypes)
        // 测试 setGrantTypeValues 方法
        var grantTypes: ArrayList<String> = ArrayList<String>()
        grantTypes.add("authorization_code")
        grantTypes.add("refresh_token")
        builder.setGrantTypeValues(grantTypes)
        // 测试 setSubjectType 方法
        builder.setSubjectType("pairwise")
        // 测试 setJwksUri 方法
        var jwksUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("jwks.example.com").build()
        builder.setJwksUri(jwksUri)
        // 测试 setJwks 方法
        var jwks: JsonObject = JsonObject()
        jwks.put("key", JsonString("value"))
        builder.setJwks(jwks)
        // 测试 setTokenEndpointAuthenticationMethod 方法
        builder.setTokenEndpointAuthenticationMethod("client_secret_basic")
        // 测试 setAdditionalParameters 方法
        var additionalParameters: Map<String, String> = HashMap<String, String>()
        additionalParameters.add("custom_param", "custom_value")
        builder.setAdditionalParameters(additionalParameters)

        var result = builder.build().jsonSerializeParams()
        testResultMap.add("test06_RegistrationRequestBuilderSetMethods_2", result.get(RegistrationRequest.PARAM_TOKEN_ENDPOINT_AUTHENTICATION_METHOD).getOrThrow().asString().getValue() == "client_secret_basic")
    }

    func test07_RegistrationRequestBuilderBuild(): Unit {
        // 创建测试数据
        var configuration: AuthorizationServiceConfiguration = createMockAuthorizationServiceConfiguration()
        var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
        redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
        var responseTypes: ArrayList<String> = ArrayList<String>()
        responseTypes.add("code")
        var grantTypes: ArrayList<String> = ArrayList<String>()
        grantTypes.add("authorization_code")
        var jwks: JsonObject = JsonObject()
        jwks.put("key", JsonString("value"))
        var additionalParameters: Map<String, String> = HashMap<String, String>()
        additionalParameters.add("custom_param", "custom_value")
        // 使用 builder 构建 RegistrationRequest
        var builder: RegistrationRequest_Builder = RegistrationRequest_Builder(configuration, redirectUris)
        builder.setResponseTypeValues(responseTypes)
            .setGrantTypeValues(grantTypes)
            .setSubjectType("public")
            .setJwks(jwks)
            .setTokenEndpointAuthenticationMethod("client_secret_basic")
            .setAdditionalParameters(additionalParameters)
        var registrationRequest: RegistrationRequest = builder.build()

        testResultMap.add("test07_RegistrationRequestBuilderBuild_1", registrationRequest.configuration.toJsonString() == configuration.toJsonString())
        testResultMap.add("test07_RegistrationRequestBuilderBuild_2", registrationRequest.redirectUris.size == redirectUris.size)
        testResultMap.add("test07_RegistrationRequestBuilderBuild_3", registrationRequest.responseTypes == responseTypes)
        testResultMap.add("test07_RegistrationRequestBuilderBuild_4", registrationRequest.grantTypes == grantTypes)
        testResultMap.add("test07_RegistrationRequestBuilderBuild_5", registrationRequest.subjectType == "public")
        testResultMap.add("test07_RegistrationRequestBuilderBuild_6", registrationRequest.jwks.toString() == jwks.toString())
        testResultMap.add("test07_RegistrationRequestBuilderBuild_7", registrationRequest.tokenEndpointAuthenticationMethod == "client_secret_basic")
        testResultMap.add("test07_RegistrationRequestBuilderBuild_8", registrationRequest.additionalParameters.get("custom_param").getOrThrow() == "custom_value")
        testResultMap.add("test07_RegistrationRequestBuilderBuild_9", registrationRequest.applicationType == "native")
    }

    func test08_RegistrationRequestBuilderEdgeCases(): Unit {
        var configuration: AuthorizationServiceConfiguration = createMockAuthorizationServiceConfiguration()
        var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
        redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())
        var builder: RegistrationRequest_Builder = RegistrationRequest_Builder(configuration, redirectUris)
        // 不设置可选参数直接构建
        var registrationRequest: RegistrationRequest = builder.build()

        testResultMap.add("test08_RegistrationRequestBuilderEdgeCases_1", registrationRequest.responseTypes.size == 0)
        testResultMap.add("test08_RegistrationRequestBuilderEdgeCases_2", registrationRequest.grantTypes.size == 0)
        testResultMap.add("test08_RegistrationRequestBuilderEdgeCases_3", registrationRequest.subjectType == "")
        testResultMap.add("test08_RegistrationRequestBuilderEdgeCases_4", registrationRequest.jwksUri.isNone())
        testResultMap.add("test08_RegistrationRequestBuilderEdgeCases_5", registrationRequest.jwks.size() == 0)
        testResultMap.add("test08_RegistrationRequestBuilderEdgeCases_6", registrationRequest.tokenEndpointAuthenticationMethod == "")
        testResultMap.add("test08_RegistrationRequestBuilderEdgeCases_7", registrationRequest.additionalParameters.size == 0)
    }

    private func createMockAuthorizationServiceConfiguration(): AuthorizationServiceConfiguration {
        var authUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("auth.example.com").build()
        var tokenUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("token.example.com").build()
        return AuthorizationServiceConfiguration(authUri, tokenUri)
    }
}