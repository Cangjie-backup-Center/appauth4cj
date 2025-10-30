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
import stdx.encoding.base64.toBase64String
import std.random.Random
import stdx.encoding.base64.fromBase64String

@Entry
@Component
public class TestUtilBase64 {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_Encode()
        test02_Base64UtilsencodeUrlWithoutPadding01()
        test03_Base64UtilsencodeUrlWithoutPadding02()
        test04_Base64UtilsencodeUrlWithoutPadding03()
        test05_requestTypeFor()
        test06_RequestParameters()
        test07_FormUrlEncode()
        test08_FormUrlEncode_withNull()
        test09_parseUriIfAvailable()
        test10_formUrlDecodeUnique()
        test11_Pair()
        test12_AuthUri()
        test13_testEncode01()
        test14_testEncode02()
        test15_testEncode03()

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

    func test01_Encode(): Unit {
         var params=Array<UInt8>()
        var re=Base64Utils.encode(params)

        testResultMap.add("test01_Encode", re == toBase64String(params))
    }

    func test02_Base64UtilsencodeUrlWithoutPadding01(): Unit {
        var params=Array<UInt8>(10000, repeat:0)
        var random=Random()
        for (i in 0..10000){
             params[i]=random.nextUInt8()
        }
        var re=Base64Utils.encodeUrlWithoutPadding(params)
        var exp_re=toBase64String(params).replace("+","-")
        exp_re=exp_re.replace("/","_")
        exp_re=exp_re.replace("=","")

        testResultMap.add("test02_Base64UtilsencodeUrlWithoutPadding01", re == exp_re)
    }

    func test03_Base64UtilsencodeUrlWithoutPadding02(): Unit {
        var params=Array<UInt8>()
        var re=Base64Utils.encodeUrlWithoutPadding(params)

        testResultMap.add("test03_Base64UtilsencodeUrlWithoutPadding02", re == toBase64String(params))
    }

    func test04_Base64UtilsencodeUrlWithoutPadding03(): Unit {
        var params=Array<UInt8>(10000, repeat:0)
        var random=Random()
        for (i in 0..9){
             params[i]=random.nextUInt8()
        }
        var re=Base64Utils.encodeUrlWithoutPadding(params)
        var exp_re=toBase64String(params).replace("+","-")
        exp_re=exp_re.replace("/","_")
        exp_re=exp_re.replace("=","")

        testResultMap.add("test04_Base64UtilsencodeUrlWithoutPadding03", re == exp_re)
    }

    func test05_requestTypeFor(): Unit {
        var testA = AuthorizationRequest_Builder(TestValues.getTestServiceConfig(), TestValues.TEST_CLIENT_ID, ResponseTypeValues.CODE, TestValues.TEST_APP_REDIRECT_URI).build()
        var testB = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setState(AuthorizationManagementUtil.generateRandomState()).build()

        testResultMap.add("test05_requestTypeFor_1", AuthorizationManagementUtil.requestTypeFor(testA) == "authorization")
        testResultMap.add("test05_requestTypeFor_2", AuthorizationManagementUtil.requestTypeFor(testB) == "end_session")
    }

    func test06_RequestParameters(): Unit {
        var testA = ClientSecretBasic("123")
        var aHeader = testA.getRequestHeaders("key")
        var aParam = testA.getRequestParameters("key")

        testResultMap.add("test06_RequestParameters_1", aHeader.size == 0)
        testResultMap.add("test06_RequestParameters_2", aParam.size == 1)

        var testB = ClientSecretPost("456")
        var bHeader = testB.getRequestHeaders("key")
        var bParam = testB.getRequestParameters("key")

        testResultMap.add("test06_RequestParameters_3", bHeader.size == 0)
        testResultMap.add("test06_RequestParameters_4", bParam.get("client_secret").getOrThrow() == "456")

        var testC = NoClientAuthentication.INSTANCE
        var cHeader = testC.getRequestHeaders("key")
        var cParam = testC.getRequestParameters("key")

        testResultMap.add("test06_RequestParameters_5", cHeader.size == 0)
        testResultMap.add("test06_RequestParameters_6", cParam.size == 1)
    }

    func test07_FormUrlEncode(): Unit {
        var parameters = HashMap<String, String>()
        parameters.add("test1", "value1")
        parameters.add("test2", "value2")
        var queryEncode = UriUtil.formUrlEncode(parameters)
        var queryDecode = UriUtil.formUrlDecode(queryEncode)

        testResultMap.add("test07_FormUrlEncode_1", queryDecode.size == 2)

        var param01 = queryDecode[0]
        var param02 = queryDecode[1]

        testResultMap.add("test07_FormUrlEncode_2", param01.getKey() == "test1")
        testResultMap.add("test07_FormUrlEncode_3", param01.getValue() == "value1")
        testResultMap.add("test07_FormUrlEncode_4", param02.getKey() == "test2")
        testResultMap.add("test07_FormUrlEncode_5", param02.getValue() == "value2")
    }

    func test08_FormUrlEncode_withNull(): Unit {
        var parameters = HashMap<String, String>()

        testResultMap.add("test08_FormUrlEncode_withNull_1", UriUtil.formUrlEncode(parameters) == "")
        testResultMap.add("test08_FormUrlEncode_withNull_2", UriUtil.formUrlDecode("").size == 0)
    }

    func test09_parseUriIfAvailable(): Unit {
        var uriOption = UriUtil.parseUriIfAvailable(TestValues.TEST_IDP_TOKEN_ENDPOINT.toString())

        testResultMap.add("test09_parseUriIfAvailable_1", uriOption.isSome())
        testResultMap.add("test09_parseUriIfAvailable_2", uriOption.getOrThrow().getScheme() == "https")

        var uriOption02 = UriUtil.parseUriIfAvailable("")
        testResultMap.add("test09_parseUriIfAvailable_3", uriOption02.isNone())
    }

    func test10_formUrlDecodeUnique(): Unit {
        var parameters = HashMap<String, String>()
        parameters.add("test1", "value1")
        parameters.add("test2", "value2")
        var queryEncode = UriUtil.formUrlEncode(parameters)
        var queryDecode = UriUtil.formUrlDecodeUnique(queryEncode)

        testResultMap.add("test10_formUrlDecodeUnique_1", queryDecode.size == 2)

        var param01 = queryDecode.get("test1")
        var param02 = queryDecode.get("test2")

        testResultMap.add("test10_formUrlDecodeUnique_2", param01.isSome())
        testResultMap.add("test10_formUrlDecodeUnique_3", param01.getOrThrow() == "value1")
        testResultMap.add("test10_formUrlDecodeUnique_4", param02.isSome())
        testResultMap.add("test10_formUrlDecodeUnique_5", param02.getOrThrow() == "value2")
    }

    func test11_Pair(): Unit {
        var parameters = Pair("key", "value")

        testResultMap.add("test11_Pair_1", parameters.getKey() == "key")
        testResultMap.add("test11_Pair_2", parameters.getValue() == "value")

        var other1 = Pair("key", "value")
        var other2 = Pair("key1", "value")
        var other3 = Pair("key", "value1")

        testResultMap.add("test11_Pair_3", parameters == other1)
        testResultMap.add("test11_Pair_4", !(parameters == other2))
        testResultMap.add("test11_Pair_5", !(parameters == other3))
    }

    func test12_AuthUri(): Unit {
        var docString = ##"{"issuer":"http://dev-frkthfphnj7l171p.us.auth0.com/","authorization_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/authorize","token_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oauth/token","device_authorization_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oauth/device/code","userinfo_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/userinfo","mfa_challenge_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/mfa/challenge","jwks_uri":"https://dev-frkthfphnj7l171p.us.auth0.com/.well-known/jwks.json","registration_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oidc/register","revocation_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oauth/revoke","scopes_supported":["openid","profile","offline_access","name","given_name","family_name","nickname","email","email_verified","picture","created_at","identities","phone","address"],"response_types_supported":["code","token","id_token","code token","code id_token","token id_token","code token id_token"],"code_challenge_methods_supported":["S256","plain"],"response_modes_supported":["query","fragment","form_post"],"subject_types_supported":["public"],"token_endpoint_auth_methods_supported":["client_secret_basic","client_secret_post","private_key_jwt","tls_client_auth","self_signed_tls_client_auth"],"token_endpoint_auth_signing_alg_values_supported":["RS256","RS384","PS256"],"claims_supported":["aud","auth_time","created_at","email","email_verified","exp","family_name","given_name","iat","identities","iss","name","nickname","phone_number","picture","sub"],"request_uri_parameter_supported":false,"request_parameter_supported":true,"id_token_signing_alg_values_supported":["HS256","RS256","PS256"],"tls_client_certificate_bound_access_tokens":true,"request_object_signing_alg_values_supported":["RS256","RS384","PS256"],"backchannel_logout_supported":true,"backchannel_logout_session_supported":true,"end_session_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oidc/logout","backchannel_authentication_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/bc-authorize","backchannel_token_delivery_modes_supported":["poll"],"global_token_revocation_endpoint":"https://dev-frkthfphnj7l171p.us.auth0.com/oauth/global-token-revocation/connection/{connectionName}","global_token_revocation_endpoint_auth_methods_supported":["global-token-revocation+jwt"]}"##
        var jsonObj = JsonValue.fromStr(docString).asObject()
        var doc = AuthorizationServiceDiscovery(jsonObj)
        var configuration = AuthorizationServiceConfiguration(doc)
        var testUri: AuthUri = AuthorizationRequest_Builder(configuration, "", ResponseTypeValues.CODE, TestValues.TEST_APP_REDIRECT_URI).build().toUri()

        testResultMap.add("", testUri.getScheme() == "https")
        testResultMap.add("", testUri.getEncodedPath() == "/authorize")
        testResultMap.add("", testUri.getPath() == "/authorize")
        testResultMap.add("", testUri.getFragment() == "")
        testResultMap.add("", testUri.getHost() == "dev-frkthfphnj7l171p.us.auth0.com")
        testResultMap.add("", testUri.getPort() == -1)
    }

    func test13_testEncode01(): Unit {
        var params = "hello & world".toArray()
        var re = Base64Utils.encode(params)
        var de = fromBase64String(re).getOrThrow()
        testResultMap.add("test17_testEncode05", String.fromUtf8(de) == "hello & world")
    }

    func test14_testEncode02(): Unit {
        var params = Array<UInt8>(10000, repeat:0)
        var re = Base64Utils.encode(params)
        var de = fromBase64String(re).getOrThrow()
        testResultMap.add("test14_testEncode02", params == de)
    }

    func test15_testEncode03(): Unit {
        var params=Array<UInt8>(256, repeat:0)
        for (i in 0..params.size){
            params[i]=UInt8(i)
        }
        var re=Base64Utils.encode(params)
        var de = fromBase64String(re).getOrThrow()
        testResultMap.add("test16_testEncode04", params == de)
    }
}