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
public class TestJsonUtils {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_Put()
        test02_Put_JsonException()
        test03_PutArray()
        test04_PutArray_JsonException()
        test05_PutJsonObject()
        test06_PutJsonObject_nullKey()
        test07_PutIfNotNullString()
        test08_PutIfNotNullString_null()
        test09_PutIfNotNullUri()
        test10_PutIfNotNullUri_null()
        test11_PutIfNotNullUri_nullKey()
        test12_PutIfNotNullLong()
        test13_PutIfNotNullLong_null()
        test14_PutIfNotNullJson()
        test15_PutIfNotNullJson_null()
        test16_GetString()
        test17_GetString_missing()
        test18_GetStringMap()
        test19_GetStringMap_nullKey()
        test20_putIfNotNull_map()
        test21_putIfNotNull_Array()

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

    func test01_Put(): Unit {
        var testKey = "key"
        var testString = "value"
        var mJson = JsonObject()
        JsonUtil.put(mJson, testKey, testString)

        testResultMap.add("test01_Put", mJson.containsKey(testKey))
    }

    func test02_Put_JsonException(): Unit {
        var mJson = JsonObject()
        JsonUtil.put(mJson, "", "")
        try {
            testResultMap.add("test02_Put_JsonException", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test02_Put_JsonException", true)
        }
    }

    func test03_PutArray(): Unit {
        var testKey = "key"
        var testArray = JsonArray()
        var mJson = JsonObject()
        JsonUtil.put(mJson, testKey, testArray)

        testResultMap.add("test03_PutArray", mJson.containsKey(testKey))
    }

    func test04_PutArray_JsonException(): Unit {
        var mJson = JsonObject()
        var testKey = "key"
        var testArray = JsonArray()
        JsonUtil.put(mJson, testKey, testArray)
        try {
            testResultMap.add("test04_PutArray_JsonException", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test04_PutArray_JsonException", true)
        }
    }

    func test05_PutJsonObject(): Unit {
        var testJson = JsonObject()
        testJson.put("key1", JsonString("value1"))
        var testKey = "key"
        var mJson = JsonObject()
        JsonUtil.put(mJson, testKey, testJson)

        testResultMap.add("test05_PutJsonObject_1", mJson.containsKey(testKey))
        testResultMap.add("test05_PutJsonObject_2", mJson.get(testKey).getOrThrow().toString() == testJson.toString())
    }

    func test06_PutJsonObject_nullKey(): Unit {
        var testJson = JsonObject()
        testJson.put("key1", JsonString("value1"))
        var mJson = JsonObject()
        JsonUtil.put(mJson, "", testJson)
        try {
            testResultMap.add("test06_PutJsonObject_nullKey", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test06_PutJsonObject_nullKey", true)
        }
    }

    func test07_PutIfNotNullString(): Unit {
        var testKey = "key"
        var testString = "value"
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, testString)
        testResultMap.add("test07_PutIfNotNullString", mJson.containsKey(testKey))
    }

    func test08_PutIfNotNullString_null(): Unit {
        var testKey = "key"
        var mJson = JsonObject()
        try {
            JsonUtil.putIfNotNull(mJson, testKey, Option<String>.None)
            testResultMap.add("test08_PutIfNotNullString_null", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test08_PutIfNotNullString_null", true)
        }
    }

    func test09_PutIfNotNullUri(): Unit {
        var testUri = AuthUri.parse("https://openid.net/")
        var testKey = "key"
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, testUri)

        testResultMap.add("test09_PutIfNotNullUri_1", mJson.containsKey(testKey))
        testResultMap.add("test09_PutIfNotNullUri_2", mJson.get(testKey).getOrThrow().asString().getValue() == "https://openid.net/")
    }

    func test10_PutIfNotNullUri_null(): Unit {
        var testKey = "key"
        var mJson = JsonObject()
        try {
            JsonUtil.putIfNotNull(mJson, testKey, Option<AuthUri>.None)
            testResultMap.add("test10_PutIfNotNullUri_null", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test10_PutIfNotNullUri_null", true)
        }
    }

    func test11_PutIfNotNullUri_nullKey(): Unit {
        var testUri = AuthUri.parse("https://openid.net/")
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, "", Option<AuthUri>.None)
        try {
            testResultMap.add("test11_PutIfNotNullUri_nullKey", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test11_PutIfNotNullUri_nullKey", true)
        }
    }

    func test12_PutIfNotNullLong(): Unit {
        var testKey = "key"
        var testInt64 = 123
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, testInt64)

        testResultMap.add("test12_PutIfNotNullLong", mJson.containsKey(testKey))
    }

    func test13_PutIfNotNullLong_null(): Unit {
        var testKey = "key"
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, Option<Int64>.None)

        try {
            testResultMap.add("test13_PutIfNotNullLong_null", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test13_PutIfNotNullLong_null", true)
        }
    }

    func test14_PutIfNotNullJson(): Unit {
        var testJson = JsonObject()
        testJson.put("key1", JsonString("value1"))

        var testKey = "key"
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, testJson)

        testResultMap.add("test14_PutIfNotNullJson", mJson.containsKey(testKey))
    }

    func test15_PutIfNotNullJson_null(): Unit {
        var testKey = "key"
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, Option<JsonObject>.None)

        try {
            testResultMap.add("test15_PutIfNotNullJson_null", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test15_PutIfNotNullJson_null", true)
        }
    }

    func test16_GetString(): Unit {
        var testKey = "key"
        var testString = "value"
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, testString)
        var resultString = JsonUtil.getString(mJson, testKey)

        testResultMap.add("test16_GetString", resultString == testString)
    }

    func test17_GetString_missing(): Unit {
        var testKey = "key"
        var mJson = JsonObject()
        try {
            var resultString = JsonUtil.getString(mJson, testKey)
            testResultMap.add("test17_GetString_missing", false)
        } catch (e: JsonException) {
            testResultMap.add("test17_GetString_missing", true)
        }
    }

    func test18_GetStringMap(): Unit {
        var testKey = "key"
        var testJson = JsonObject()
        testJson.put("a", JsonString("1"))
        testJson.put("b", JsonString("2"))
        testJson.put("c", JsonString("3"))

        var mRealJson = JsonObject()
        mRealJson.put(testKey, testJson)
        var map = JsonUtil.getStringMap(mRealJson, testKey)

        testResultMap.add("test18_GetStringMap_1", map.size == testJson.size())
        testResultMap.add("test18_GetStringMap_2", map.contains("a"))
        testResultMap.add("test18_GetStringMap_3", map.get("a").getOrThrow() == "1")
        testResultMap.add("test18_GetStringMap_4", map.contains("b"))
        testResultMap.add("test18_GetStringMap_5", map.get("b").getOrThrow() == "2")
        testResultMap.add("test18_GetStringMap_6", map.contains("c"))
        testResultMap.add("test18_GetStringMap_7", map.get("c").getOrThrow() == "3")
    }

    func test19_GetStringMap_nullKey(): Unit {
        var mRealJson = JsonObject()
        JsonUtil.getStringMap(mRealJson, "")
        try {
            testResultMap.add("test19_GetStringMap_nullKey", false)
        } catch (e: IllegalStateException) {
            testResultMap.add("test19_GetStringMap_nullKey", true)
        }
    }

    func test20_putIfNotNull_map(): Unit {
        var mRealJson = JsonObject()
        var map: HashMap<String, String> = HashMap<String, String>()
        map.add("a", "valueA")
        map.add("b", "valueB")
        JsonUtil.putIfNotNull(mRealJson, "key", map)

        var jsonToMap: HashMap<String, String> = JsonUtil.toMap(mRealJson)
        var v1 = jsonToMap.get("a")
        var v2 = jsonToMap.get("b")

        testResultMap.add("test20_putIfNotNull_map_1", v1.isSome())
        testResultMap.add("test20_putIfNotNull_map_2", v2.isSome())
//        testResultMap.add("test20_putIfNotNull_map_3", v1.getOrThrow() == "valueA")
//        testResultMap.add("test20_putIfNotNull_map_4", v2.getOrThrow() == "valueB")
    }

    func test21_putIfNotNull_Array(): Unit {
        var mRealJson = JsonObject()
        var array: Array<String> = ["a", "b"]
        JsonUtil.putIfNotNull(mRealJson, "key", array)
        try {
            var tmp = JsonUtil.getStringList(mRealJson, "key1")
            testResultMap.add("test21_putIfNotNull_Array_1", false)
        } catch (e: JsonException) {
            testResultMap.add("test21_putIfNotNull_Array_1", true)
        }

        var list: ArrayList<String> = JsonUtil.getStringList(mRealJson, "key")

        testResultMap.add("test21_putIfNotNull_Array_2", list.size == 2)
        testResultMap.add("test21_putIfNotNull_Array_3", list.contains("a"))
        testResultMap.add("test21_putIfNotNull_Array_4", list.contains("b"))
    }
}