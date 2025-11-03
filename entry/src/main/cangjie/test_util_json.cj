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
        test11_PutUriList()
        test12_PutIfNotNullLong()
        test13_PutIfNotNullLong_null()
        test14_PutIfNotNullJson()
        test15_PutIfNotNullJson_null()
        test16_GetString()
        test17_GetString_missing()
        test18_GetStringMap()
        test19_GetStringMap_OtherKey()
        test20_putIfNotNull_map()
        test21_putIfNotNull_Array()
        test22_toList()
        test23_toUriList()
        test24_getT()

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
                        test05_PutJsonObject()
                        test04_PutArray_JsonException()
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

        testResultMap.add("test01_Put_1", JsonUtil.getStringIfDefined(mJson, testKey) == testString)
        testResultMap.add("test01_Put_2", JsonUtil.getStringIfDefined(mJson, "aaa") == "")
    }

    func test02_Put_JsonException(): Unit {
        var testKey = "key"
        var testString = "value"
        var mJson = JsonObject()
        JsonUtil.put(mJson, testKey, testString)
        try {
            JsonUtil.getString(mJson, "aaa")
            testResultMap.add("test02_Put_JsonException", false)
        } catch (e: JsonException) {
            testResultMap.add("test02_Put_JsonException", true)
        }
    }

    func test03_PutArray(): Unit {
        var testKey = "key"
        var tmp: Array<String> = ["value1", "value2"]
        var testArray = JsonUtil.toJsonArray(tmp)
        var mJson = JsonObject()
        JsonUtil.put(mJson, testKey, testArray)
        var resultError = JsonUtil.getStringListIfDefined(mJson, "aaa")
        testResultMap.add("test03_PutArray_1", resultError.size == 0)
        var result = JsonUtil.getStringListIfDefined(mJson, testKey)
        testResultMap.add("test03_PutArray_2", result.size == 2)
        testResultMap.add("test03_PutArray_3", result.contains("value1"))
        testResultMap.add("test03_PutArray_4", result.contains("value2"))
    }

    func test04_PutArray_JsonException(): Unit {
        var mJson = JsonObject()
        var testKey = "key"
        var testArray = JsonArray()
        JsonUtil.put(mJson, testKey, testArray)

        testResultMap.add("test04_PutArray_JsonException", JsonUtil.getStringList(mJson, testKey).size == 0)
    }

    func test05_PutJsonObject(): Unit {
        var testJson = JsonObject()
        testJson.put("key1", JsonString("value1"))
        var testKey = "key"
        var mJson = JsonObject()
        JsonUtil.put(mJson, testKey, testJson)

        testResultMap.add("test05_PutJsonObject_1", mJson.containsKey(testKey))
        testResultMap.add("test05_PutJsonObject_2", mJson.get(testKey).getOrThrow().toString() == testJson.toString())

        var result = JsonUtil.getJsonObjectIfDefined(mJson, testKey)
        testResultMap.add("test05_PutJsonObject_3", result.get("key1").getOrThrow().asString().getValue() == "value1")

        var result2 = JsonUtil.getJsonObjectIfDefined(mJson, "aaa")
        testResultMap.add("test05_PutJsonObject_2", result2.getFields().size == 0)
    }

    func test06_PutJsonObject_nullKey(): Unit {
        var testJson = JsonObject()
        testJson.put("key1", JsonString("value1"))
        var mJson = JsonObject()
        JsonUtil.put(mJson, "", testJson)
        var result = mJson.get("").getOrThrow().toString()
        testResultMap.add("test06_PutJsonObject_nullKey_1", result.contains("key1"))
        testResultMap.add("test06_PutJsonObject_nullKey_2", result.contains("value1"))

        var testJson2 = JsonObject()
        testJson2.put("key2", JsonString("value2"))
        JsonUtil.put(mJson, "", testJson2)

        var result2 = mJson.get("").getOrThrow().toString()
        testResultMap.add("test06_PutJsonObject_nullKey_3", result2.contains("key2"))
        testResultMap.add("test06_PutJsonObject_nullKey_4", result2.contains("value2"))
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
        JsonUtil.putIfNotNull(mJson, testKey, Option<String>.None)
        testResultMap.add("test08_PutIfNotNullString_null", mJson.get(testKey).isNone())
    }

    func test09_PutIfNotNullUri(): Unit {
        var testUri = AuthUri.parse("https://openid.net/")
        var testKey = "key"
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, testUri)
        var result = JsonUtil.getUri(mJson, testKey)

        testResultMap.add("test09_PutIfNotNullUri_1", result.toString().contains("https://openid.net/"))
        testResultMap.add("test09_PutIfNotNullUri_2", JsonUtil.getUriIfDefined(mJson, "aa").isNone())
    }

    func test10_PutIfNotNullUri_null(): Unit {
        var testKey = "key"
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, Option<AuthUri>.None)
        testResultMap.add("test10_PutIfNotNullUri_null", JsonUtil.getUriIfDefined(mJson, testKey).isNone())

        try {
            var result = JsonUtil.getUri(mJson, testKey)
            testResultMap.add("test10_PutIfNotNullUri_null", false)
        } catch (e: NoneValueException) {
            testResultMap.add("test10_PutIfNotNullUri_null", true)
        }
    }

    func test11_PutUriList(): Unit {
        // getUriList
        // toJsonArray(list: Array<AuthUri>)
        var testKey = "key"
        var testUri1 = AuthUri.parse("https://openid.net1/")
        var testUri2 = AuthUri.parse("https://openid.net2/")
        var testUri3 = AuthUri.parse("https://openid.net3/")
        var testUri = JsonUtil.toJsonArray([testUri1, testUri2, testUri3])
        var mJson = JsonObject()
        JsonUtil.put(mJson, testKey, testUri)
        var result = JsonUtil.getUriList(mJson, testKey)

        testResultMap.add("test11_PutIfNotNullUri_nullKey_1", testUri1.toString() == result[0].toString())
        testResultMap.add("test11_PutIfNotNullUri_nullKey_2", testUri2.toString() == result[1].toString())
        testResultMap.add("test11_PutIfNotNullUri_nullKey_3", testUri3.toString() == result[2].toString())

        try {
            JsonUtil.getUriList(mJson, "aaa")
            testResultMap.add("test11_PutIfNotNullUri_nullKey_4", false)
        } catch (e: JsonException) {
            testResultMap.add("test11_PutIfNotNullUri_nullKey_4", true)
        }
    }

    func test12_PutIfNotNullLong(): Unit {
        var testKey = "key"
        var testInt64 = 123
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, testInt64)

        testResultMap.add("test12_PutIfNotNullLong", JsonUtil.getInt64IfDefined(mJson, testKey) == testInt64)
    }

    func test13_PutIfNotNullLong_null(): Unit {
        var testKey = "key"
        var mJson = JsonObject()
        JsonUtil.putIfNotNull(mJson, testKey, Option<Int64>.None)
        testResultMap.add("test13_PutIfNotNullLong_null", JsonUtil.getInt64IfDefined(mJson, testKey) == -1)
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
        testResultMap.add("test15_PutIfNotNullJson_null", mJson.get(testKey).isNone())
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
        var testMap: HashMap<String, String> = HashMap<String, String>()
        testMap.add("a", "1")
        testMap.add("b", "2")
        testMap.add("c", "3")
        var testJson = JsonUtil.mapToJsonObject(testMap)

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

    func test19_GetStringMap_OtherKey(): Unit {
        var mRealJson = JsonObject()
        var map = JsonUtil.getStringMap(mRealJson, "aa")
        testResultMap.add("test19_GetStringMap_nullKey", map.size == 0)
    }

    func test20_putIfNotNull_map(): Unit {
        var mRealJson = JsonObject()
        var map: HashMap<String, String> = HashMap<String, String>()
        map.add("a", "valueA")
        map.add("b", "valueB")
        JsonUtil.putIfNotNull(mRealJson, "key", map)

        var jsonToMap: HashMap<String, String> = JsonUtil.toMap(mRealJson)
        var v = jsonToMap.get("key")
        testResultMap.add("test20_putIfNotNull_map_1", v.isSome())

        if (v.isNone()) {
        	return
        }
        testResultMap.add("test20_putIfNotNull_map_2", v.getOrThrow().contains("a"))
        testResultMap.add("test20_putIfNotNull_map_3", v.getOrThrow().contains("valueA"))
        testResultMap.add("test20_putIfNotNull_map_4", v.getOrThrow().contains("b"))
        testResultMap.add("test20_putIfNotNull_map_5", v.getOrThrow().contains("valueB"))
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

        try {
            JsonUtil.getStringList(mRealJson, "aaa")
            testResultMap.add("test21_putIfNotNull_Array_5", false)
        } catch (e: JsonException) {
            testResultMap.add("test21_putIfNotNull_Array_6", true)
        }
    }

    func test22_toList(): Unit {
        var array: Array<String> = ["a", "b"]
        var arrayJson: JsonArray = JsonUtil.toJsonArray(array)
        var resultArray = JsonUtil.toList(arrayJson)

        testResultMap.add("test22_toList_1", resultArray.size == 2)
        testResultMap.add("test22_toList_2", resultArray.contains("a"))
        testResultMap.add("test22_toList_3", resultArray.contains("b"))
    }

    func test23_toUriList(): Unit {
        var uri1 = AuthUri.parse("https://jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c#ge")
        var uri2 = AuthUri.parse("https://a:b@c.com:1111/d/e/f?id=2&name=a#ge")

        var array: Array<AuthUri> = [uri1, uri2]
        var arrayJson: JsonArray = JsonUtil.toJsonArray(array)

        var resultArray = JsonUtil.toUriList(arrayJson)
        testResultMap.add("test23_toUriList_1", resultArray.size == 2)

        var resulUri1 = resultArray[0]
        var resulUri2 = resultArray[1]
        testResultMap.add("test23_toUriList_2", resulUri1.getScheme() == "https")
        testResultMap.add("test23_toUriList_3", resulUri1.getPort() == 8888)
        testResultMap.add("test23_toUriList_4", resulUri1.getPath() == "/public/manuals/appliances")

        testResultMap.add("test23_toUriList_5", resulUri2.getQueryParameterNames().toArray() == ["id", "name"])
        testResultMap.add("test23_toUriList_6", resulUri2.getQueryParameter("name") == "a")
    }

    func test24_getT(): Unit {
        var uriTmp = AuthUri.parse("https://jankin:123456@books.com:8888/public/manuals/appliances?id=1&name=jankin&test=a,b,c#ge")
        var uri = AuthUri.parse("https://a:b@c.com:1111/d/e/f?id=2&name=a#ge")

        var array: Array<String> = ["a", "b"]
        var arrayJson: JsonArray = JsonUtil.toJsonArray(array)

        var mRealJson = JsonObject()
        JsonUtil.put(mRealJson, "keyA", "true")
        JsonUtil.put(mRealJson, "keyB", "bbb")
        JsonUtil.putIfNotNull(mRealJson, "keyC", uri)
        JsonUtil.put(mRealJson, "keyD", arrayJson)

        var fieldA: Field<Bool> = Field<Bool>("keyA", false)
        var fieldB: Field<String> = Field<String>("keyB", "")
        var fieldC: Field<AuthUri> = Field<AuthUri>("keyC", uriTmp)
        var defaultValue: ArrayList<String> = ArrayList<String>()
        var fieldD: ListField<String> = ListField<String>("keyD", defaultValue)

        var resultA = JsonUtil.get<Bool>(mRealJson, fieldA) ?? false
        var resultB = JsonUtil.get<String>(mRealJson, fieldB) ?? ""
        var resultC = JsonUtil.get<AuthUri>(mRealJson, fieldC) ?? uriTmp
        var resultD = JsonUtil.get<String>(mRealJson, fieldD)

        testResultMap.add("test24_getT_1", resultA)
        testResultMap.add("test24_getT_2", resultB == "bbb")
        testResultMap.add("test24_getT_3", resultC.getQueryParameter("id") == "2")
        testResultMap.add("test24_getT_4", resultD.toArray() == array)
    }
}