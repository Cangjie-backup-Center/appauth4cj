/**
 * Created on 2025/9/29
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import std.collection.ArrayList
import appauth.*
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue
import stdx.encoding.json.JsonString
import stdx.encoding.json.JsonArray
import std.collection.Map
import std.collection.HashMap

@Entry
@Component
public class RegistrationRequestTest {
    @State
    var message: String = "Hello World"

    let scroller = Scroller()
    func build() {
        Column {
            Scroll() {
                Column(2) {
                    Text(message)
                    Button("testRegistrationRequestConstants")
                        .fontSize(14)
                        .id("testRegistrationRequestConstants")
                        .onClick {
                            =>
                                // 测试类中的常量
                                if (RegistrationRequest.APPLICATION_TYPE_NATIVE == "native" && RegistrationRequest.SUBJECT_TYPE_PAIRWISE == "pairwise" && RegistrationRequest.SUBJECT_TYPE_PUBLIC == "public") {
                                	message = "true"
                                } else {
                                	message = "false"
                                }
                        }

                    Button("testRegistrationRequestConstructorAndProperties")
                        .fontSize(14)
                        .id("testRegistrationRequestConstructorAndProperties")
                        .onClick {
                            =>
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

                                // 验证属性

                                if (registrationRequest.configuration.toJsonString() == configuration.toJsonString()
                                    && registrationRequest.redirectUris.size == redirectUris.size
                                    && registrationRequest.responseTypes == responseTypes
                                    && registrationRequest.grantTypes == grantTypes
                                    && registrationRequest.subjectType == "pairwise"
                                    && registrationRequest.jwksUri.getOrThrow().toString() == jwksUri.getOrThrow().toString()
                                    && registrationRequest.jwks.toString() == jwks.toString()
                                    && registrationRequest.tokenEndpointAuthenticationMethod == "client_secret_basic"
                                    && registrationRequest.additionalParameters.size == additionalParameters.size
                                    && registrationRequest.applicationType == "native") {
                                	message = "true"
                                } else {
                                	message = "false"
                                }
                        }

                    Button("testRegistrationRequestJsonSerialization")
                        .fontSize(14)
                        .id("testRegistrationRequestJsonSerialization")
                        .onClick {
                            =>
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
                                if (jsonString.contains("\"custom_param\":\"custom_value\"")) {
                                	message = "true"
                                } else {
                                	message = "false"
                                }

                                // 测试 jsonSerialize 方法
                                var jsonObject: JsonObject = registrationRequest.jsonSerialize()
                                if (jsonObject.containsKey("configuration") && jsonObject.containsKey("additionalParameters")) {
                                	message = message + "true"
                                } else {
                                	message = message + "false"
                                }

                                // 测试 jsonSerializeString 方法
                                var jsonString2: String = registrationRequest.jsonSerializeString()
                                if (jsonString2.contains("\"application_type\":\"native\"") && jsonString2.contains("\"subject_type\":\"public\"")) {
                                	message = message + "true"
                                } else {
                                	message = message + "false"
                                }

                                // 测试 jsonSerializeParams 方法
                                var paramsJson: JsonObject = registrationRequest.jsonSerializeParams()
                                if (paramsJson.containsKey("redirect_uris")
                                    && paramsJson.containsKey("application_type")
                                    && paramsJson.containsKey("response_types")
                                    && paramsJson.containsKey("grant_types")
                                    && paramsJson.containsKey("subject_type")
                                    && paramsJson.containsKey("jwks")
                                    && paramsJson.containsKey("token_endpoint_auth_method")
                                ) {
                                	message = message + "true"
                                } else {
                                	message = message + "false"
                                }
                        }

                    Button("testRegistrationRequestJsonDeserialization")
                        .fontSize(14)
                        .id("testRegistrationRequestJsonDeserialization")
                        .onClick {
                            =>
                                // 测试 jsonDeserialize(String) 方法异常情况
                                try {
                                    var registrationRequest: RegistrationRequest = RegistrationRequest.jsonDeserialize("")
                                    // 应该抛出异常
                                    message = "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("jsonStr must not be empty or null")) {
                                        message = "true"
                                    }
                                }
                                // 测试正常的 jsonDeserialize 方法（需要完整的JSON结构）
                                // 由于依赖复杂的AuthorizationServiceConfiguration，这里只测试异常路径
                        }

                    Button("testRegistrationRequestBuilderConstructor")
                        .fontSize(14)
                        .id("testRegistrationRequestBuilderConstructor")
                        .onClick {
                            =>
                                // 测试正常构造
                                var configuration: AuthorizationServiceConfiguration = TestValues.getTestServiceConfig()
                                var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
                                redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())

                                var builder: RegistrationRequest_Builder = RegistrationRequest_Builder(configuration, redirectUris)

                                // 测试空 redirectUris 异常
                                try {
                                    var emptyRedirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
                                    var builder2: RegistrationRequest_Builder = RegistrationRequest_Builder(configuration, emptyRedirectUris)
                                    // 应该抛出异常
                                    message = "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("redirectUriValues cannot be null")) {
                                        message = "true"
                                    }
                                }
                        }

                    Button("testRegistrationRequestBuilderSetMethods")
                        .fontSize(14)
                        .id("testRegistrationRequestBuilderSetMethods")
                        .onClick {
                            =>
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
                                    // 应该抛出异常
                                    message = "false"
                                } catch (e: NoneValueException) {
                                    if (e.message.contains("redirectUriValues cannot be null")) {
                                        message = "true"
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
                        }

                    Button("testRegistrationRequestBuilderBuild")
                        .fontSize(14)
                        .id("testRegistrationRequestBuilderBuild")
                        .onClick {
                            =>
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

                                // 验证构建的对象属性

                                if (registrationRequest.configuration.toJsonString() == configuration.toJsonString()
                                    && registrationRequest.redirectUris.size == redirectUris.size
                                    && registrationRequest.responseTypes == responseTypes
                                    && registrationRequest.grantTypes == grantTypes
                                    && registrationRequest.subjectType == "public"
                                    && registrationRequest.jwks.toString() == jwks.toString()
                                    && registrationRequest.tokenEndpointAuthenticationMethod == "client_secret_basic"
                                    && registrationRequest.additionalParameters.get("custom_param").getOrThrow() == "custom_value"
                                    && registrationRequest.applicationType == "native") {
                                	message = "true"
                                } else {
                                	message = "false"
                                }
                        }

                    Button("testRegistrationRequestBuilderEdgeCases")
                        .fontSize(14)
                        .id("testRegistrationRequestBuilderEdgeCases")
                        .onClick {
                            =>
                                // 测试使用空集合构建
                                var configuration: AuthorizationServiceConfiguration = createMockAuthorizationServiceConfiguration()
                                var redirectUris: ArrayList<AuthUri> = ArrayList<AuthUri>()
                                redirectUris.add(Uri_Builder().setScheme("https").decodedAuthority("example.com").build())

                                var builder: RegistrationRequest_Builder = RegistrationRequest_Builder(configuration, redirectUris)

                                // 不设置可选参数直接构建
                                var registrationRequest: RegistrationRequest = builder.build()

                                // 验证默认值
                                if (registrationRequest.responseTypes.size == 0
                                    && registrationRequest.grantTypes.size == 0
                                    && registrationRequest.subjectType == ""
                                    && registrationRequest.jwksUri.isNone()
                                    && registrationRequest.jwks.size() == 0
                                    && registrationRequest.tokenEndpointAuthenticationMethod == ""
                                    && registrationRequest.additionalParameters.size == 0) {
	                                message = "true"
                                } else {
                                	message = "false"
                                }
                        }
                }
            }
        }
    }

    private func createMockAuthorizationServiceConfiguration(): AuthorizationServiceConfiguration {
        var authUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("auth.example.com").build()
        var tokenUri: AuthUri = Uri_Builder().setScheme("https").decodedAuthority("token.example.com").build()
        return AuthorizationServiceConfiguration(authUri, tokenUri)
    }
}
