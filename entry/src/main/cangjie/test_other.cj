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
    	var url: String = "https://jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c#ge"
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
        testResultMap.add("test01_AuthUri_3", getSchemeSpecificPartTest == "//jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c")
        testResultMap.add("test01_AuthUri_4", getEncodedSchemeSpecificPartTest == "//jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c")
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
        testResultMap.add("test01_AuthUri_15", getQueryTest == "id=1&name=jankin&test=a,b,c")
        testResultMap.add("test01_AuthUri_16", getEncodedQueryTest == "id=1&name=jankin&test=a,b,c")

        var getQueryParameterTest = testUri.getQueryParameter("name")
        var getQueryParameterNamesTest = testUri.getQueryParameterNames()
        var getQueryParametersTest = testUri.getQueryParameters("test")

        testResultMap.add("test01_AuthUri_17", getQueryParameterTest == "jankin")
        var nameList = ["id", "name", "test"]
        testResultMap.add("test01_AuthUri_18", getQueryParameterNamesTest.toArray() == nameList)
        var valueList = ["a","b","c"]
        testResultMap.add("test01_AuthUri_19", getQueryParametersTest.toArray() == valueList)

        Hilog.error(222, "test", "getQueryParametersTest1---------> ${getQueryParametersTest}")
        Hilog.error(222, "test", "getQueryParametersTest2---------> ${valueList}")
    }

    func test02_AuthUri_Builder() {
        var url: String = "https://jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c#ge"
        var testUriBuilderDecoded = Uri_Builder()
        testUriBuilderDecoded.setScheme("https")
        testUriBuilderDecoded.decodedAuthority("jankin:123456@books.com:8888")
        testUriBuilderDecoded.decodedPath("/public/manuals")
        testUriBuilderDecoded.appendDecodedPath("appliances")
        testUriBuilderDecoded.decodedQuery("id=1&name=jankin&test=a,b,c")
        testUriBuilderDecoded.decodedFragment("ge")
        var decodedUri = testUriBuilderDecoded.build()

        testResultMap.add("test02_AuthUri_Builder_1", decodedUri.toString() == url)

        var testUriBuilderEncoded = Uri_Builder()
        testUriBuilderEncoded.setScheme("https")
        testUriBuilderEncoded.encodedAuthority("jankin:123456@books.com:8888")
        testUriBuilderEncoded.encodedPath("/public/manuals")
        testUriBuilderEncoded.appendEncodedPath("appliances")
        testUriBuilderEncoded.encodedQuery("id=1&name=jankin&test=a,b,c")
        testUriBuilderEncoded.encodedFragment("ge")

        var encodedUri = testUriBuilderEncoded.build()
        testResultMap.add("test02_AuthUri_Builder_2", encodedUri.toString() == url)
        testResultMap.add("test02_AuthUri_Builder_2", encodedUri.getQuery() == "id=1&name=jankin&test=a,b,c")

        testUriBuilderEncoded.clearQuery()
        testUriBuilderEncoded.appendQueryParameter("id", "2")
        testUriBuilderEncoded.appendQueryParameter("name", "ann")
        testUriBuilderEncoded.appendQueryParameter("test", "e,f,g" )
        var encodedUri2 = testUriBuilderEncoded.build()

        testResultMap.add("test02_AuthUri_Builder_3", encodedUri2.getQuery() == "id=2&name=ann&test=e,f,g")
    }
}