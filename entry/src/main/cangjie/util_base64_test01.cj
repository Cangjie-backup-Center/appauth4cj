/**
 * Created on 2025/9/29
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog
import stdx.encoding.base64.toBase64String
import appauth.Base64Utils
import std.random.Random
import std.collection.HashMap
import appauth.UriUtil
import appauth.AuthorizationRequest
import appauth.EndSessionRequest
import appauth.AuthorizationManagementUtil
import appauth.ClientSecretBasic
import appauth.ClientSecretPost
import appauth.NoClientAuthentication
import appauth.AuthorizationRequest_Builder
import appauth.EndSessionRequest_Builder
import appauth.ResponseTypeValues
import appauth.Pair
import appauth.AuthUri

@Entry
@Component
public class UtilBase64Test01 {

    @State @Watch[messageLog] // 结果显示，true为正确-符合预期，false为错误-不符合预期
    var resultMessage: String = ""

    func messageLog(): Unit {
    	Hilog.error(222, "UtilTest01", resultMessage)
    }

    func build() {
        Column {
            Scroll() {
                Row(2) {
                    Column() {
                        Button("testEncode01")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode01")
                        .onClick {
                            =>
                                var params=Array<UInt8>()
                                var re=Base64Utils.encode(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testEncode01 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode01 =====> false"
                                }
                        }

                    Button("testEncode02")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode02")
                        .onClick {
                            =>
                                var params=Array<UInt8>(10000, repeat:0)
                                var re=Base64Utils.encode(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testEncode02 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode02 =====> false"
                                }
                        }

                    Button("testEncode03")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode03")
                        .onClick {
                            =>
                                var params="hello & world".toArray()
                                var re=Base64Utils.encode(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testEncode03 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode03 =====> false"
                                }
                        }

                    Button("testEncode04")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode04")
                        .onClick {
                            =>
                                var params=Array<UInt8>(256, repeat:0)
                                for (i in 0..params.size){
                                    params[i]=UInt8(i)
                                }
                                var re=Base64Utils.encode(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testEncode04 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode04 =====> false"
                                }

                        }

                    Button("testEncode05")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode05")
                        .onClick {
                            =>
                                var params="hello & world".toArray()
                                var re=Base64Utils.encode(Base64Utils.encode(params).toArray())
                                if (re == toBase64String(toBase64String(params).toArray())) {
                                	resultMessage = "方法:testEncode05 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode05 =====> false"
                                }
                        }

                    Button("testBase64UtilsencodeUrlWithoutPadding01")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testBase64UtilsencodeUrlWithoutPadding01")
                        .onClick {
                            =>
                                var params=Array<UInt8>(10000, repeat:0)
                                var random=Random()
                                for (i in 0..10000){
                                     params[i]=random.nextUInt8()
                                }
                                var re=Base64Utils.encodeUrlWithoutPadding(params)
                                var exp_re=toBase64String(params).replace("+","-")
                                exp_re=exp_re.replace("/","_")
                                exp_re=exp_re.replace("=","")
                                if (re == exp_re) {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding01 =====> true"
                                } else {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding01 =====> false"
                                }

                        }

                    Button("testBase64UtilsencodeUrlWithoutPadding02")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testBase64UtilsencodeUrlWithoutPadding02")
                        .onClick {
                            =>
                                var params=Array<UInt8>()
                                var re=Base64Utils.encodeUrlWithoutPadding(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding02 =====> true"
                                } else {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding02 =====> false"
                                }
                        }

                    Button("testBase64UtilsencodeUrlWithoutPadding03")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testBase64UtilsencodeUrlWithoutPadding03")
                        .onClick {
                            =>
                                var params=Array<UInt8>(10000, repeat:0)
                                var random=Random()
                                for (i in 0..9){
                                     params[i]=random.nextUInt8()
                                }
                                var re=Base64Utils.encodeUrlWithoutPadding(params)
                                var exp_re=toBase64String(params).replace("+","-")
                                exp_re=exp_re.replace("/","_")
                                exp_re=exp_re.replace("=","")
                                if (re == exp_re) {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding03 =====> true"
                                } else {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding03 =====> false"
                                }
                        }

                    Button("requestTypeFor")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("requestTypeFor")
                        .onClick {
                            =>
                                var testA = AuthorizationRequest_Builder(TestValues.getTestServiceConfig(), TestValues.TEST_CLIENT_ID, ResponseTypeValues.CODE, TestValues.TEST_APP_REDIRECT_URI).build()
                                var testB = EndSessionRequest_Builder(TestValues.getTestServiceConfig()).setState(AuthorizationManagementUtil.generateRandomState()).build()
                                if (AuthorizationManagementUtil.requestTypeFor(testA) == "authorization") {
                                    resultMessage = "方法:requestTypeFor =====> true"
                                } else {
                                    resultMessage = "方法:requestTypeFor =====> false"
                                }

                                if (AuthorizationManagementUtil.requestTypeFor(testB) == "end_session") {
                                    resultMessage = "方法:requestTypeFor =====> true"
                                } else {
                                    resultMessage = "方法:requestTypeFor =====> false"
                                }
                        }

                    Button("getRequestParameters")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("getRequestParameters")
                        .onClick {
                            =>
                                var testA = ClientSecretBasic("123")
                                var aHeader = testA.getRequestHeaders("key")
                                var aParam = testA.getRequestParameters("key")
                                if (aHeader.size == 0) {
                                    resultMessage = "方法:getRequestParameters =====> true"
                                } else {
                                    resultMessage = "方法:getRequestParameters =====> false"
                                }
                                if (aParam.size == 1) {
                                    resultMessage = "方法:getRequestParameters =====> true"
                                } else {
                                    resultMessage = "方法:getRequestParameters =====> false"
                                }

                                var testB = ClientSecretPost("456")
                                var bHeader = testB.getRequestHeaders("key")
                                var bParam = testB.getRequestParameters("key")
                                if (bHeader.size == 0) {
                                    resultMessage = "方法:getRequestParameters =====> true"
                                } else {
                                    resultMessage = "方法:getRequestParameters =====> false"
                                }
                                if (bParam.size == 1) {
                                    resultMessage = "方法:getRequestParameters =====> true"
                                } else {
                                    resultMessage = "方法:getRequestParameters =====> false"
                                }

                                var testC = NoClientAuthentication.INSTANCE
                                var cHeader = testC.getRequestHeaders("key")
                                var cParam = testC.getRequestParameters("key")
                                if (cHeader.size == 0) {
                                    resultMessage = "方法:getRequestParameters =====> true"
                                } else {
                                    resultMessage = "方法:getRequestParameters =====> false"
                                }
                                if (cParam.size == 1) {
                                    resultMessage = "方法:getRequestParameters =====> true"
                                } else {
                                    resultMessage = "方法:getRequestParameters =====> false"
                                }
                        }


                    Button("testFormUrlEncode")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testFormUrlEncode")
                        .onClick {
                            =>
                                var parameters = HashMap<String, String>()
                                parameters.add("test1", "value1")
                                parameters.add("test2", "value2")
                                var queryEncode = UriUtil.formUrlEncode(parameters)
                                var queryDecode = UriUtil.formUrlDecode(queryEncode)
                                if (queryDecode.size == 2) {
                                    resultMessage = "方法:testFormUrlEncode01 =====> true"
                                } else {
                                    resultMessage = "方法:testFormUrlEncode01 =====> false"
                                }

                                var param01 = queryDecode[0]
                                var param02 = queryDecode[1]
                                if (param01.getKey() == "test1") {
                                    if (param01.getValue() == "value1") {
                                        resultMessage = "方法:testFormUrlEncode02 =====> true"
                                    } else {
                                        resultMessage = "方法:testFormUrlEncode02 =====> false"
                                    }
                                } else {
                                    if (param01.getKey() == "value2") {
                                        resultMessage = "方法:testFormUrlEncode02 =====> true"
                                    } else {
                                        resultMessage = "方法:testFormUrlEncode02 =====> false"
                                    }
                                }

                                if (param02.getKey() == "test1") {
                                    if (param02.getValue() == "value1") {
                                        resultMessage = "方法:testFormUrlEncode03 =====> true"
                                    } else {
                                        resultMessage = "方法:testFormUrlEncode03 =====> false"
                                    }
                                } else {
                                    if (param02.getKey() == "value2") {
                                        resultMessage = "方法:testFormUrlEncode03 =====> true"
                                    } else {
                                        resultMessage = "方法:testFormUrlEncode03 =====> false"
                                    }
                                }
                        }


                    Button("testFormUrlEncode_withNull")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testFormUrlEncode_withNull")
                        .onClick {
                            =>
                                var parameters = HashMap<String, String>()
                                if (UriUtil.formUrlEncode(parameters) == "") {
                                    resultMessage = "方法:testFormUrlEncode_withNull01 =====> true"
                                } else {
                                    resultMessage = "方法:testFormUrlEncode_withNull01 =====> false"
                                }

                                if (UriUtil.formUrlDecode("").size == 0) {
                                    resultMessage = "方法:testFormUrlEncode_withNull02 =====> true"
                                } else {
                                    resultMessage = "方法:testFormUrlEncode_withNull02 =====> false"
                                }
                        }

                    Button("parseUriIfAvailable")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("parseUriIfAvailable")
                        .onClick {
                            =>
                                var uriOption = UriUtil.parseUriIfAvailable(TestValues.TEST_IDP_TOKEN_ENDPOINT.toString())
                                if (uriOption.isSome()) {
                                    if (uriOption.getOrThrow().getScheme() == "https") {
                                    	resultMessage = "方法:parseUriIfAvailable01 =====> true"
                                    } else {
                                    	resultMessage = "方法:parseUriIfAvailable01 =====> false"
                                    }
                                } else {
                                    resultMessage = "方法:parseUriIfAvailable01 =====> false"
                                }

                                var uriOption02 = UriUtil.parseUriIfAvailable("")
                                if (uriOption02.isSome()) {
                                    resultMessage = "方法:parseUriIfAvailable02 =====> false"
                                } else {
                                	resultMessage = "方法:parseUriIfAvailable02 =====> true"
                                }
                        }

                    Button("formUrlDecodeUnique")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("formUrlDecodeUnique")
                        .onClick {
                            =>
                                var parameters = HashMap<String, String>()
                                parameters.add("test1", "value1")
                                parameters.add("test2", "value2")
                                var queryEncode = UriUtil.formUrlEncode(parameters)
                                var queryDecode = UriUtil.formUrlDecodeUnique(queryEncode)
                                if (queryDecode.size == 2) {
                                    resultMessage = "方法:formUrlDecodeUnique01 =====> true"
                                } else {
                                    resultMessage = "方法:formUrlDecodeUnique01 =====> false"
                                }

                                var param01 = queryDecode.get("test1")
                                var param02 = queryDecode.get("test2")
                                if (param01.isSome()) {
                                    if (param01.getOrThrow() == "value1") {
                                        resultMessage = "方法:formUrlDecodeUnique02 =====> true"
                                    } else {
                                        resultMessage = "方法:formUrlDecodeUnique02 =====> false"
                                    }
                                } else {
                                    resultMessage = "方法:formUrlDecodeUnique02 =====> false"
                                }

                                if (param02.isSome()) {
                                    if (param02.getOrThrow() == "value2") {
                                        resultMessage = "方法:formUrlDecodeUnique03 =====> true"
                                    } else {
                                        resultMessage = "方法:formUrlDecodeUnique03 =====> false"
                                    }
                                } else {
                                    resultMessage = "方法:formUrlDecodeUnique03 =====> false"
                                }
                        }

                    }.width(50.percent)

                    Column() {

                        Button("testPair")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPair")
                            .onClick {
                                =>
                                    var parameters = Pair("key", "value")

                                    if (parameters.getKey() == "key" && parameters.getValue() == "value") {
                                        resultMessage = "方法:testPair01 =====> true"
                                    } else {
                                        resultMessage = "方法:testPair01 =====> false"
                                    }

                                    var other1 = Pair("key", "value")
                                    var other2 = Pair("key1", "value")
                                    var other3 = Pair("key", "value1")

                                    if (parameters == other1 && !(parameters == other2) && !(parameters == other3)) {
                                        resultMessage = "方法:testPair02 =====> true"
                                    } else {
                                        resultMessage = "方法:testPair02 =====> false"
                                    }
                            }

                        Button("testAuthUri")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testAuthUri")
                            .onClick {
                                =>
                                    var uri = AuthUri.parse(TestValues.TEST_JSON)
                                    resultMessage = "方法:testAuthUri =====> ${uri.getScheme()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getSchemeSpecificPart()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedSchemeSpecificPart()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedAuthority()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getAuthority()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedPath()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getPath()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedQuery()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getQuery()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedFragment()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getFragment()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.toString()}"

                                    resultMessage = "方法:testAuthUri =====> ${uri.getUserInfo()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getEncodedUserInfo()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getHost()}"
                                    resultMessage = "方法:testAuthUri =====> ${uri.getPort()}"
                            }

                        Button("testHierarchicaUri")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testHierarchicaUri")
                            .onClick {
                                =>
                                    var uri = AuthUri.parse(TestValues.TEST_JSON).buildUpon().build()
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getScheme()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getSchemeSpecificPart()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedSchemeSpecificPart()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedAuthority()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getAuthority()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedPath()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getPath()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedQuery()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getQuery()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedFragment()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getFragment()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.toString()}"

                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getUserInfo()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getEncodedUserInfo()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getHost()}"
                                    resultMessage = "方法:testHierarchicaUri =====> ${uri.getPort()}"
                            }

                    }.width(50.percent)

                }
            }
        }
    }
}