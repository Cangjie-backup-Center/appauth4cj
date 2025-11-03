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

        Hilog.error(222, "test", "toStringTest---------> ${toStringTest}")
        Hilog.error(222, "test", "getSchemeTest---------> ${getSchemeTest}")
        Hilog.error(222, "test", "getSchemeSpecificPartTest---------> ${getSchemeSpecificPartTest}")
        Hilog.error(222, "test", "getEncodedSchemeSpecificPartTest---------> ${getEncodedSchemeSpecificPartTest}")
        Hilog.error(222, "test", "getFragmentTest---------> ${getFragmentTest}")
        Hilog.error(222, "test", "getEncodedFragmentTest---------> ${getEncodedFragmentTest}")
        Hilog.error(222, "test", "getAuthorityTest---------> ${getAuthorityTest}")
        Hilog.error(222, "test", "getEncodedAuthorityTest---------> ${getEncodedAuthorityTest}")
        Hilog.error(222, "test", "getUserInfoTest---------> ${getUserInfoTest}")
        Hilog.error(222, "test", "getEncodedUserInfoTest---------> ${getEncodedUserInfoTest}")

        Hilog.error(222, "test", "getHostTest---------> ${getHostTest}")
        Hilog.error(222, "test", "getPortTest---------> ${getPortTest}")
        Hilog.error(222, "test", "getPathTest---------> ${getPathTest}")
        Hilog.error(222, "test", "getEncodedPathTest---------> ${getEncodedPathTest}")
        Hilog.error(222, "test", "getQueryTest---------> ${getQueryTest}")
        Hilog.error(222, "test", "getEncodedQueryTest---------> ${getEncodedQueryTest}")

        var getQueryParameterTest = testUri.getQueryParameter("name")
        var getQueryParameterNamesTest = testUri.getQueryParameterNames()
        var getQueryParametersTest = testUri.getQueryParameters("test")

        Hilog.error(222, "test", "getQueryParameterTest---------> ${getQueryParameterTest}")
        Hilog.error(222, "test", "getQueryParameterNamesTest---------> ${getQueryParameterNamesTest}")
        Hilog.error(222, "test", "getQueryParametersTest---------> ${getQueryParametersTest}")

//        toStringTest---------> https://jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c#ge
//        getSchemeTest---------> https
//        getSchemeSpecificPartTest---------> //jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c
//        getEncodedSchemeSpecificPartTest---------> //jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c
//        getFragmentTest---------> ge
//        getEncodedFragmentTest---------> ge
//        getAuthorityTest---------> jankin:123456@books.com:8888
//        getEncodedAuthorityTest---------> jankin:123456@books.com:8888
//        getUserInfoTest---------> jankin:123456
//        getEncodedUserInfoTest---------> jankin:123456
//        getHostTest---------> books.com
//        getPortTest---------> 8888
//        getPathTest---------> /public/manuals/appliances
//        getEncodedPathTest---------> /public/manuals/appliances
//        getQueryTest---------> id=1&name=jankin&test=a,b,c
//        getEncodedQueryTest---------> id=1&name=jankin&test=a,b,c
//        getQueryParameterTest---------> jankin
//        getQueryParameterNamesTest---------> [id, name, test]
//        getQueryParametersTest---------> [a,b,c]
//        testResultString ------------> {}

    }

    func test02_AuthUri_Hierarchica() {
        var url: String = "https://jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c#ge"
        var testUri = AuthUri.parse(url).buildUpon().build()
    }
}