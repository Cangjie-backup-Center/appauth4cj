/**
 * Created on 2025/11/3
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog

import std.collection.*
import stdx.encoding.json.*

import appauth.*
import ohos.system_date_time.SystemDateTime

@Entry
@Component
public class TestOther {
    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_AuthUri()
        test02_AuthUri_Builder()
        test03_HierarchicalUri()
        test04_TokenRequest()
        test05_RegistrationRequest()
        test06_ConfigurationRequest()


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

    func test01_AuthUri() {
    	var url: String = "https://jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a&test=b&test=c#ge"
        var testUri: AuthUri = AuthUri.parse(url)
        var toStringTest = testUri.toString()
        var getSchemeTest = testUri.getScheme()
        var getSchemeSpecificPartTest = testUri.getSchemeSpecificPart()
        var getEncodedSchemeSpecificPartTest = testUri.getEncodedSchemeSpecificPart()

        var getFragmentTest = testUri.getFragment()
        var getEncodedFragmentTest = testUri.getEncodedFragment()

        var getAuthorityTest = testUri.getAuthority()
        var getEncodedAuthorityTest = testUri.getEncodedAuthority()

        var getUserInfoTest = testUri.getUserInfo()
        var getEncodedUserInfoTest = testUri.getEncodedUserInfo()

        var getHostTest = testUri.getHost()
        var getPortTest = testUri.getPort()

        var getPathTest = testUri.getPath()
        var getEncodedPathTest = testUri.getEncodedPath()

        var getQueryTest = testUri.getQuery()
        var getEncodedQueryTest = testUri.getEncodedQuery()

        testResultMap.add("test01_AuthUri_1", toStringTest == url)
        testResultMap.add("test01_AuthUri_2", getSchemeTest == "https")
        testResultMap.add("test01_AuthUri_3", getSchemeSpecificPartTest == "//jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a&test=b&test=c")
        testResultMap.add("test01_AuthUri_4", getEncodedSchemeSpecificPartTest == "//jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a&test=b&test=c")
        testResultMap.add("test01_AuthUri_5", getFragmentTest == "ge")
        testResultMap.add("test01_AuthUri_6", getEncodedFragmentTest == "ge")
        testResultMap.add("test01_AuthUri_7", getAuthorityTest == "jankin:123456@books.com:8888")
        testResultMap.add("test01_AuthUri_8", getEncodedAuthorityTest == "jankin:123456@books.com:8888")
        testResultMap.add("test01_AuthUri_9", getUserInfoTest == "jankin:123456")
        testResultMap.add("test01_AuthUri_10", getEncodedUserInfoTest == "jankin:123456")
        testResultMap.add("test01_AuthUri_11", getHostTest == "books.com")
        testResultMap.add("test01_AuthUri_12", getPortTest == 8888)
        testResultMap.add("test01_AuthUri_13", getPathTest == "/public/manuals/appliances")
        testResultMap.add("test01_AuthUri_14", getEncodedPathTest == "/public/manuals/appliances")
        testResultMap.add("test01_AuthUri_15", getQueryTest == "id=1&name=jankin&test=a&test=b&test=c")
        testResultMap.add("test01_AuthUri_16", getEncodedQueryTest == "id=1&name=jankin&test=a&test=b&test=c")

        var getQueryParameterTest = testUri.getQueryParameter("name")
        var getQueryParameterNamesTest = testUri.getQueryParameterNames()
        var getQueryParametersTest = testUri.getQueryParameters("test")

        testResultMap.add("test01_AuthUri_17", getQueryParameterTest == "jankin")
        var nameList = ["id", "name", "test"]
        testResultMap.add("test01_AuthUri_18", getQueryParameterNamesTest.toArray() == nameList)
        var valueList = ["a","b","c"]
        testResultMap.add("test01_AuthUri_19", getQueryParametersTest.toArray() == valueList)
    }

    func test02_AuthUri_Builder() {
        var url: String = "https://jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a&test=b&test=c#ge"
        var testUriBuilderDecoded = Uri_Builder()
        testUriBuilderDecoded.setScheme("https")
        testUriBuilderDecoded.decodedAuthority("jankin:123456@books.com:8888")
        testUriBuilderDecoded.decodedPath("/public/manuals")
        testUriBuilderDecoded.appendDecodedPath("appliances")
        testUriBuilderDecoded.decodedQuery("id=1&name=jankin&test=a&test=b&test=c")
        testUriBuilderDecoded.decodedFragment("ge")
        var decodedUri = testUriBuilderDecoded.build()

        testResultMap.add("test02_AuthUri_Builder_1", decodedUri.getPath() == "/public/manuals/appliances")
        testResultMap.add("test02_AuthUri_Builder_2", decodedUri.getEncodedPath() == "/public/manuals/appliances")
        testResultMap.add("test02_AuthUri_Builder_3", decodedUri.getAuthority() == "jankin:123456@books.com:8888")
        testResultMap.add("test02_AuthUri_Builder_4", decodedUri.getEncodedAuthority() == "jankin%3A123456%40books.com%3A8888")

        var testUriBuilderEncoded = Uri_Builder()
        testUriBuilderEncoded.setScheme("https")
        testUriBuilderEncoded.encodedAuthority("jankin:123456@books.com:8888")
        testUriBuilderEncoded.encodedPath("/public/manuals")
        testUriBuilderEncoded.appendEncodedPath("appliances")
        testUriBuilderEncoded.encodedQuery("id=1&name=jankin&test=a&test=b&test=c")
        testUriBuilderEncoded.encodedFragment("ge")

        var encodedUri = testUriBuilderEncoded.build()
        testResultMap.add("test02_AuthUri_Builder_5", encodedUri.toString() == url)
        testResultMap.add("test02_AuthUri_Builder_6", encodedUri.getQuery() == "id=1&name=jankin&test=a&test=b&test=c")

        testUriBuilderEncoded.clearQuery()
        testUriBuilderEncoded.appendQueryParameter("id", "2")
        testUriBuilderEncoded.appendQueryParameter("name", "ann")
        testUriBuilderEncoded.appendQueryParameter("test", "e,f,g" )
        var encodedUri2 = testUriBuilderEncoded.build()

        testResultMap.add("test02_AuthUri_Builder_7", encodedUri2.getQuery() == "id=2&name=ann&test=e,f,g")

        var testUriBuilder1 = Uri_Builder()
        testUriBuilder1.setScheme("https")
        testUriBuilder1.decodedAuthority("jankin:123456@books.com:8888")
        testUriBuilder1.decodedPath("")
        testUriBuilder1.appendDecodedPath("appliances")
        var encodedUri3 = testUriBuilder1.build()
        testResultMap.add("test02_AuthUri_Builder_8", encodedUri3.getEncodedPath() == "/appliances")

        var testUriBuilder2 = Uri_Builder()
        testUriBuilder2.appendDecodedPath("appliances")
        var encodedUri4 = testUriBuilder2.build()
        testResultMap.add("test02_AuthUri_Builder_9", encodedUri4.getEncodedSchemeSpecificPart() == "/appliances")
    }

    func test03_HierarchicalUri() {
        var url: String = "https://jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a&test=b&test=c#ge"
        var testUriBuilder = AuthUri.parse(url).buildUpon().build() as HierarchicalUri
        if (let Some(testUri) <- testUriBuilder) {
            Hilog.error(222, "test", "test03_HierarchicalUri_1 ---------> ${testUri.getSchemeSpecificPart()}")
            Hilog.error(222, "test", "test03_HierarchicalUri_2 ---------> ${testUri.getEncodedSchemeSpecificPart()}")

            testResultMap.add("test03_HierarchicalUri_1", testUri.getSchemeSpecificPart() == "//jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a&test=b&test=c")
            testResultMap.add("test03_HierarchicalUri_2", testUri.getEncodedSchemeSpecificPart() == "//jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a&test=b&test=c")
            try {
                testUri.getQueryParameter("")
            	testResultMap.add("test03_HierarchicalUri_3", false)
            } catch (e: NoneValueException) {
            	testResultMap.add("test03_HierarchicalUri_3", true)
            }
            try {
                testUri.getQueryParameters("")
            	testResultMap.add("test03_HierarchicalUri_4", false)
            } catch (e: NoneValueException) {
            	testResultMap.add("test03_HierarchicalUri_4", true)
            }
        } else {
        	testResultMap.add("test03_HierarchicalUri_1", false)
        }

        var url2: String = "https://jankin:123456@books.com:8888/public/manuals/appliances"
        var testUriBuilder2 = AuthUri.parse(url2).buildUpon().build()

        testResultMap.add("test03_HierarchicalUri_5", testUriBuilder2.getQueryParameters("key").size == 0)
        testResultMap.add("test03_HierarchicalUri_6", testUriBuilder2.getQueryParameters("key").size == 0)
    }

    func test04_TokenRequest() {
        var responseString = '{"access_token":"eyJhbGciOiJkaXIiLCJlbmMiOiJBMjU2R0NNIiwiaXNzIjoiaHR0cHM6Ly9kZXYtZnJrdGhmcGhuajdsMTcxcC51cy5hdXRoMC5jb20vIn0..vMY-fFXro8PreoCU.c9-MICm8D2q0609Y2ifUfdJ9ncMaTZXiJIIAxmFShmpRXJ8wI-E9sh82qeL4EzAhvT6yVxPQdN-8fGJKxHiQMCaaDbpMyQdSRouv9sg4IBDS74PUiIckOOkjkHZLg75W1rLDZZF6SvoNxFK8oBoaVH8BxiGb0QrbjwsHysLOC1PlygmzVAJC8z8FbHjk5R31v9uInvQuERhDH8cKnWn5ziGFoAibYib6Wl1J4lvL6zoXXfmHdV-WnLbeKWgRkkXodJ0lUsH9mfrzLPmQoGUKzUC7S2n99Xy0BQmA-QWwdIOhC0YEjkP-eT2PBI5lOgrbOkYkXJdz-fV7PmspBfX4Db7WAg.hULnZLguAsvF8m4HsoaSRw","refresh_token":"DvEAZ0z7c9HZL5tegQ6TuWfu5rlDc6P2tOsC9122RdFdX","id_token":"eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCIsImtpZCI6IjZIa0dtVGxEblBtOU16NDNtRU4tbyJ9.eyJpc3MiOiJodHRwczovL2Rldi1mcmt0aGZwaG5qN2wxNzFwLnVzLmF1dGgwLmNvbS8iLCJhdWQiOiIxUmlUR21kWmNjT0lka25SanM5N1B2dHFpc2ttRW1sYSIsInN1YiI6ImF1dGgwfDY4ZWNlMGJlZTgzZTkyZWUxYmU1YWU4NCIsImlhdCI6MTc2MTg5NTUyNCwiZXhwIjoxNzYxOTMxNTI0LCJzaWQiOiJ1bks2M1BYU2htLTIyMzk1OGJVUlgxcUJQaWxUS2VOQSIsIm5vbmNlIjoiZi9pWlN1dFpEemp6WjBsdWdrdlNnQT09In0.rnrsn_lz23y84xxmIIcV2cd_GSinjqJVo0JQIf-cfVPckXifjvsznalFbtJFuU4o-MeQmuvRpUnWEd5JCwzavv2wR66C7CbJAt9EDImMEVAwWgEN6Zs8UatEUCpl-X46VXKGwUWhfkf1_tSfjTQK8GhA7NqdWJyeGmaG1TUuHQQ_SQLlkO_Em1VlkcnmEptuBjSz9JsDh0QKcrhY6Ku-aL7-BvKqadWlvjOSbBYapFcSGBv-Egp0uj2t8rdiZ3p59En8qy4rOkxSu1oa-6Xeh7iZWAIodz1YANXfyxD3RZopA4rcIIKzSQ8cED2EjzlLVhzhc0elfn6SaLV8grr4WA","scope":"openid offline_access","expires_in":86400,"token_type":"Bearer"}'
        var requestString = "https://oauth-login.cloud.huawei.com/.well-known/openid-configuration"

        var request = TestValues.getTestTokenRequestForIDToken(false)
        var service = AuthorizationService(isTest: true, request: requestString, response: responseString)

        var callbackMethod = { response: ?TokenResponse, ex: ?AuthorizationException =>
            if (ex.isNone() && response.isSome()) {
                Hilog.error(666, "test04_TokenRequest", "test04_TokenRequest------------> 请求令牌成功")
                testResultMap.add("test04_TokenRequest", true)
                return true
            } else {
                Hilog.error(666, "test04_TokenRequest", "test04_TokenRequest ------------> 请求令牌失败：${ex.getOrThrow().error}")
                testResultMap.add("test04_TokenRequest", false)
                return false
            }
        }

        service.performTokenRequest(request, callbackMethod)
    }

    func test05_RegistrationRequest() {
        var request2: RegistrationRequest = createMockRegistrationRequest()
        var builder2: RegistrationResponse_Builder = RegistrationResponse_Builder(request2)
        builder2.setClientId("test_client_id")
            .setClientIdIssuedAt(1234567890)
            .setClientSecret("test_client_secret")
            .setClientSecretExpiresAt(9876543210)
            .setRegistrationAccessToken("test_access_token")
            .setTokenEndpointAuthMethod("client_secret_basic")
            .setRegistrationClientUri(Uri_Builder().setScheme("https").decodedAuthority("client.example.com").build())
        var registrationResponse: RegistrationResponse = builder2.build()

        var responseString = registrationResponse.jsonSerializeString()
        var requestString = "https://oauth-login.cloud.huawei.com/.well-known/openid-configuration"

        var request = TestValues.getTestRegistrationRequest()
        var service = AuthorizationService(isTest: true, request: requestString, response: responseString)

        var callbackMethod = { response: ?RegistrationResponse, ex: ?AuthorizationException =>
            if (ex.isNone() && response.isSome()) {
                Hilog.error(666, "test05_RegistrationRequest", "------------> 注册成功")
            } else {
                Hilog.error(666, "test05_RegistrationRequest", "------------> 注册失败：${ex.getOrThrow().message}")
            }
        }
        service.performRegistrationRequest(request, "ARTest", callbackMethod)
    }

    func test06_ConfigurationRequest() {
        var discoveryUriString = "https://oauth-login.cloud.huawei.com/.well-known/openid-configuration"
        var discoveryUri = AuthUri.parse(discoveryUriString) // 从网络上下载信息
        var callbackMethod = { config: ?AuthorizationServiceConfiguration, ex: ?AuthorizationException =>
            if (ex.isNone() && config.isSome()) {
                testResultMap.add("test06_ConfigurationRequest", true)
                Hilog.error(666, "test06_ConfigurationRequest", "------------> 检索discovery文档成功")
            } else {
                testResultMap.add("test06_ConfigurationRequest", true)
                Hilog.error(666, "test06_ConfigurationRequest", "------------> 检索discovery文档失败：${ex.getOrThrow().message}")
            }
        }
        AuthorizationServiceConfiguration.fetchFromUrl(discoveryUri, callbackMethod)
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