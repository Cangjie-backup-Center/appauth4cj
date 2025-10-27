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
        test13_HierarchicaUri()
        test14_testEncode02()
        test15_testEncode03()
        test16_testEncode04()
        test17_testEncode05()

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
        testResultMap.add("test06_RequestParameters_4", bParam.size == 1)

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

        testResultMap.add("test09_parseUriIfAvailable_3", uriOption02.isSome())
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
        var uri = AuthUri.parse(TestValues.TEST_JSON)

//        resultMessage = "方法:testAuthUri =====> ${uri.getScheme()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getSchemeSpecificPart()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedSchemeSpecificPart()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedAuthority()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getAuthority()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedPath()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getPath()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedQuery()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getQuery()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedFragment()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getFragment()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.toString()}"
//
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getUserInfo()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedUserInfo()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getHost()}"
//                                    resultMessage = "方法:testAuthUri =====> ${uri.getPort()}"
//
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
    }

    func test13_HierarchicaUri(): Unit {
        var uri = AuthUri.parse(TestValues.TEST_JSON).buildUpon().build()

//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getScheme()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getSchemeSpecificPart()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedSchemeSpecificPart()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedAuthority()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getAuthority()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedPath()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getPath()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedQuery()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getQuery()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedFragment()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getFragment()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.toString()}"
//
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getUserInfo()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedUserInfo()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getHost()}"
//        resultMessage = "方法:testHierarchicaUri =====> ${uri.getPort()}"
//
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
//        testResultMap.add("", false)
    }

    func test14_testEncode02(): Unit {
        var params=Array<UInt8>(10000, repeat:0)
        var re=Base64Utils.encode(params)

        testResultMap.add("test14_testEncode02", re == toBase64String(params))
    }

    func test15_testEncode03(): Unit {
        var params="hello & world".toArray()
        var re=Base64Utils.encode(params)

        testResultMap.add("test15_testEncode03", re == toBase64String(params))
    }

    func test16_testEncode04(): Unit {
        var params=Array<UInt8>(256, repeat:0)
        for (i in 0..params.size){
            params[i]=UInt8(i)
        }
        var re=Base64Utils.encode(params)

        testResultMap.add("test16_testEncode04", re == toBase64String(params))
    }

    func test17_testEncode05(): Unit {
        var params="hello & world".toArray()
        var re=Base64Utils.encode(Base64Utils.encode(params).toArray())

        testResultMap.add("test17_testEncode05", re == toBase64String(toBase64String(params).toArray()))
    }
}