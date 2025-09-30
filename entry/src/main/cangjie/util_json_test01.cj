/**
 * Created on 2025/9/29
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog
import appauth.AuthUri
import appauth.AuthUri
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonArray
import std.collection.HashMap
import stdx.encoding.json.JsonValue
import stdx.encoding.json.JsonString
import appauth.JsonUtil
import stdx.encoding.json.JsonException
import std.collection.ArrayList

@Entry
@Component
public class JsonUtilsTest01 {

    @State @Watch[messageLog] // 结果显示，true为正确-符合预期，false为错误-不符合预期
    var resultMessage: String = ""

    func messageLog(): Unit {
    	Hilog.error(222, "AuthorizationResponseTest", resultMessage)
    }

    func build() {
        Column {
            Scroll() {
                Row(2) {
                    Column() {
                        Button("testPut")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPut")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var testString = "value"
                                    var mJson = JsonObject()
                                    JsonUtil.put(mJson, testKey, testString)
                                    if (mJson.containsKey(testKey)) {
                                    	resultMessage = "方法:testPut =====> true"
                                    } else {
                                    	resultMessage = "方法:testPut =====> false"
                                    }
                            }

                        Button("testPut_JsonException")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPut_JsonException")
                            .onClick {
                                =>
                                    var mJson = JsonObject()
                                    JsonUtil.put(mJson, "", "")
                                    try {
                                        resultMessage = "方法:testPut_JsonException =====> false"
                                    } catch (e: IllegalStateException) {
                                    	resultMessage = "方法:testPut_JsonException =====> true"
                                    }
                            }

                        Button("testPutArray")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutArray")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var testArray = JsonArray()
                                    var mJson = JsonObject()
                                    JsonUtil.put(mJson, testKey, testArray)
                                    if (mJson.containsKey(testKey)) {
                                    	resultMessage = "方法:testPutArray =====> true"
                                    } else {
                                    	resultMessage = "方法:testPutArray =====> false"
                                    }
                            }

                        Button("testPutArray_JsonException")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutArray_JsonException")
                            .onClick {
                                =>
                                    var mJson = JsonObject()
                                    var testKey = "key"
                                    var testArray = JsonArray()
                                    JsonUtil.put(mJson, testKey, testArray)
                                    try {
                                        resultMessage = "方法:testPutArray_JsonException =====> false"
                                    } catch (e: IllegalStateException) {
                                    	resultMessage = "方法:testPutArray_JsonException =====> true"
                                    }
                            }

                        Button("testPutJsonObject")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutJsonObject")
                            .onClick {
                                =>
                                    var testJson = JsonObject()
                                    testJson.put("key1", JsonString("value1"))

                                    var testKey = "key"
                                    var mJson = JsonObject()
                                    JsonUtil.put(mJson, testKey, testJson)
                                    if (mJson.containsKey(testKey)) {
                                    	resultMessage = "方法:testPutJsonObject01 =====> true"
                                        if (mJson.get(testKey).getOrThrow().toString() == testJson.toString()) {
                                    	    resultMessage = "方法:testPutJsonObject02 =====> true"
                                        } else {
                                        	resultMessage = "方法:testPutJsonObject02 =====> false"
                                        }
                                    } else {
                                        resultMessage = "方法:testPutJsonObject01 =====> false"
                                    }
                            }

                        Button("testPutJsonObject_nullKey")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutJsonObject_nullKey")
                            .onClick {
                                =>
                                    var testJson = JsonObject()
                                    testJson.put("key1", JsonString("value1"))

                                    var mJson = JsonObject()
                                    JsonUtil.put(mJson, "", testJson)
                                    try {
                                        resultMessage = "方法:testPutJsonObject_nullKey =====> false"
                                    } catch (e: IllegalStateException) {
                                    	resultMessage = "方法:testPutJsonObject_nullKey =====> true"
                                    }
                            }

                        Button("testPutIfNotNullString")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutIfNotNullString")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var testString = "value"
                                    var mJson = JsonObject()
                                    JsonUtil.putIfNotNull(mJson, testKey, testString)
                                    if (mJson.containsKey(testKey)) {
                                    	resultMessage = "方法:testPutIfNotNullString =====> true"
                                    } else {
                                    	resultMessage = "方法:testPutIfNotNullString =====> false"
                                    }
                            }

                        Button("testPutIfNotNullString_null")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutIfNotNullString_null")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var mJson = JsonObject()
                                    try {
                                        JsonUtil.putIfNotNull(mJson, testKey, Option<String>.None)
                                        resultMessage = "方法:testPutIfNotNullString_null =====> false"
                                    } catch (e: IllegalStateException) {
                                    	resultMessage = "方法:testPutIfNotNullString_null =====> true"
                                    }
                            }

                        Button("testPutIfNotNullUri")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutIfNotNullUri")
                            .onClick {
                                =>
                                    var testUri = AuthUri.parse("https://openid.net/")

                                    var testKey = "key"
                                    var mJson = JsonObject()
                                    JsonUtil.putIfNotNull(mJson, testKey, testUri)
                                    if (mJson.containsKey(testKey)) {
                                    	resultMessage = "方法:testPutIfNotNullUri01 =====> true"
                                        if (mJson.get(testKey).getOrThrow().asString().getValue() == "https://openid.net/") {
                                    	    resultMessage = "方法:testPutIfNotNullUri02 =====> true"
                                        } else {
                                        	resultMessage = "方法:testPutIfNotNullUri02 =====> false"
                                        }
                                    } else {
                                        resultMessage = "方法:testPutIfNotNullUri01 =====> false"
                                    }
                            }

                        Button("testPutIfNotNullUri_null")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutIfNotNullUri_null")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var mJson = JsonObject()
                                    try {
                                        JsonUtil.putIfNotNull(mJson, testKey, Option<AuthUri>.None)
                                        resultMessage = "方法:testPutIfNotNullUri_null =====> false"
                                    } catch (e: IllegalStateException) {
                                    	resultMessage = "方法:testPutIfNotNullUri_null =====> true"
                                    }
                            }

                        Button("testPutIfNotNullUri_nullKey")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutIfNotNullUri_nullKey")
                            .onClick {
                                =>
                                    var testUri = AuthUri.parse("https://openid.net/")

                                    var mJson = JsonObject()
                                    JsonUtil.putIfNotNull(mJson, "", Option<AuthUri>.None)
                                    try {
                                        resultMessage = "方法:testPutIfNotNullUri_nullKey =====> false"
                                    } catch (e: IllegalStateException) {
                                    	resultMessage = "方法:testPutIfNotNullUri_nullKey =====> true"
                                    }
                            }

                    }.width(50.percent)

                    Column() {
                        Button("testPutIfNotNullLong")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutIfNotNullLong")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var testInt64 = 123
                                    var mJson = JsonObject()
                                    JsonUtil.putIfNotNull(mJson, testKey, testInt64)

                                    if (mJson.containsKey(testKey)) {
                                    	resultMessage = "方法:testPutIfNotNullLong =====> true"
                                    } else {
                                    	resultMessage = "方法:testPutIfNotNullLong =====> false"
                                    }
                            }

                        Button("testPutIfNotNullLong_null")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutIfNotNullLong_null")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var mJson = JsonObject()
                                    JsonUtil.putIfNotNull(mJson, testKey, Option<Int64>.None)

                                    try {
                                        resultMessage = "方法:testPutIfNotNullLong_null =====> false"
                                    } catch (e: IllegalStateException) {
                                    	resultMessage = "方法:testPutIfNotNullLong_null =====> true"
                                    }
                            }

                        Button("testPutIfNotNullJson")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutIfNotNullJson")
                            .onClick {
                                =>
                                    var testJson = JsonObject()
                                    testJson.put("key1", JsonString("value1"))

                                    var testKey = "key"
                                    var mJson = JsonObject()
                                    JsonUtil.putIfNotNull(mJson, testKey, testJson)

                                    if (mJson.containsKey(testKey)) {
                                    	resultMessage = "方法:testPutIfNotNullJson =====> true"
                                    } else {
                                    	resultMessage = "方法:testPutIfNotNullJson =====> false"
                                    }
                            }

                        Button("testPutIfNotNullJson_null")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testPutIfNotNullJson_null")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var mJson = JsonObject()
                                    JsonUtil.putIfNotNull(mJson, testKey, Option<JsonObject>.None)

                                    try {
                                        resultMessage = "方法:testPutIfNotNullJson_null =====> false"
                                    } catch (e: IllegalStateException) {
                                    	resultMessage = "方法:testPutIfNotNullJson_null =====> true"
                                    }
                            }

                        Button("testGetString")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testGetString")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var testString = "value"
                                    var mJson = JsonObject()
                                    JsonUtil.putIfNotNull(mJson, testKey, testString)
                                    var resultString = JsonUtil.getString(mJson, testKey)

                                    if (resultString == testString) {
                                    	resultMessage = "方法:testGetString =====> true"
                                    } else {
                                    	resultMessage = "方法:testGetString =====> false"
                                    }
                            }

                        Button("testGetString_missing")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testGetString_missing")
                            .onClick {
                                =>
                                    var testKey = "key"
                                    var mJson = JsonObject()
                                    try {
                                        var resultString = JsonUtil.getString(mJson, testKey)
                                        resultMessage = "方法:testGetString_missing =====> false"
                                    } catch (e: JsonException) {
                                    	resultMessage = "方法:testGetString_missing =====> true"
                                    }
                            }

                        Button("testGetStringMap")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testGetStringMap")
                            .onClick {
                                =>
                                    var testKey = "key"

                                    var testJson = JsonObject()
                                    testJson.put("a", JsonString("1"))
                                    testJson.put("b", JsonString("2"))
                                    testJson.put("c", JsonString("3"))

                                    var mRealJson = JsonObject()
                                    mRealJson.put(testKey, testJson)

                                    var map = JsonUtil.getStringMap(mRealJson, testKey)

                                    if (map.size == testJson.size()) {
                                    	resultMessage = "方法:testGetStringMap01 =====> true"
                                    } else {
                                    	resultMessage = "方法:testGetStringMap01 =====> false"
                                    }

                                    if (map.contains("a")) {
                                    	resultMessage = "方法:testGetStringMap02 =====> true"
                                        if (map.get("a").getOrThrow() == "1") {
                                            resultMessage = "方法:testGetStringMap03 =====> true"
                                        } else {
                                            resultMessage = "方法:testGetStringMap03 =====> false"
                                        }
                                    } else {
                                    	resultMessage = "方法:testGetStringMap02 =====> false"
                                    }

                                    if (map.contains("b")) {
                                    	resultMessage = "方法:testGetStringMap04 =====> true"
                                        if (map.get("b").getOrThrow() == "2") {
                                            resultMessage = "方法:testGetStringMap05 =====> true"
                                        } else {
                                            resultMessage = "方法:testGetStringMap05 =====> false"
                                        }
                                    } else {
                                    	resultMessage = "方法:testGetStringMap04 =====> false"
                                    }

                                    if (map.contains("c")) {
                                    	resultMessage = "方法:testGetStringMap06 =====> true"
                                        if (map.get("c").getOrThrow() == "3") {
                                            resultMessage = "方法:testGetStringMap07 =====> true"
                                        } else {
                                            resultMessage = "方法:testGetStringMap07 =====> false"
                                        }
                                    } else {
                                    	resultMessage = "方法:testGetStringMap06 =====> false"
                                    }
                            }

                        Button("testGetStringMap_nullKey")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testGetStringMap_nullKey")
                            .onClick {
                                =>
                                    var mRealJson = JsonObject()
                                    JsonUtil.getStringMap(mRealJson, "")
                                    try {
                                        resultMessage = "方法:testGetStringMap_nullKey =====> false"
                                    } catch (e: IllegalStateException) {
                                    	resultMessage = "方法:testGetStringMap_nullKey =====> true"
                                    }
                            }

                        Button("testputIfNotNull_map")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testputIfNotNull_map")
                            .onClick {
                                =>
                                    var mRealJson = JsonObject()
                                    var map: HashMap<String, String> = HashMap<String, String>()
                                    map.add("a", "valueA")
                                    map.add("b", "valueB")
                                    JsonUtil.putIfNotNull(mRealJson, "key", map)

                                    var jsonToMap: HashMap<String, String> = JsonUtil.toMap(mRealJson)
                                    var v1 = jsonToMap.get("a")
                                    var v2 = jsonToMap.get("b")
                                    if (v1.isSome() && v2.isSome()) {
                                    	if (v1.getOrThrow() == "valueA" && v2.getOrThrow() == "valueB") {
                                    		resultMessage = "方法:testputIfNotNull_map =====> true"
                                    	} else {
                                    		resultMessage = "方法:testputIfNotNull_map =====> false"
                                    	}
                                    } else {
                                    	resultMessage = "方法:testputIfNotNull_map =====> false"
                                    }
                            }

                        Button("testputIfNotNull_Array")
                            .fontSize(10).width(100.percent).margin(5)
                            .id("testputIfNotNull_Array")
                            .onClick {
                                =>
                                    var mRealJson = JsonObject()
                                    var array: Array<String> = ["a", "b"]
                                    JsonUtil.putIfNotNull(mRealJson, "key", array)
                                    try {
                                        var tmp = JsonUtil.getStringList(mRealJson, "key1")
                                        resultMessage = "方法:testputIfNotNull_Array01 =====> false"
                                    } catch (e: JsonException) {
                                    	resultMessage = "方法:testputIfNotNull_Array01 =====> true"
                                    }

                                    var list: ArrayList<String> = JsonUtil.getStringList(mRealJson, "key")
                                    if (list.size == 2 && list.contains("a") && list.contains("b")) {
                                        resultMessage = "方法:testputIfNotNull_Array02 =====> true"
                                    } else {
                                        resultMessage = "方法:testputIfNotNull_Array02 =====> false"
                                    }
                            }

                    }.width(50.percent)

                }.width(100.percent)
            }
        }
    }
}
