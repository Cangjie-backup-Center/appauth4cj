package ohos_app_cangjie_entry_test.LLT

import std.unittest.*
import std.unittest.common.*
import std.unittest.testmacro.*
import ohos.ui_test.*
import appauth.*
import std.collection.HashMap
import stdx.encoding.json.JsonObject
import ohos.hilog.Hilog
import stdx.encoding.json.JsonValue

@Test
class TestExample {
    @TestCase
    func testLevel0(): Unit {
        let driver = Driver.create()

        // TestAuthState -------------------------------------------------------------
        driver.findComponent(On().id("TestAuthState")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestAuthState: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestAuthState))

        driver.pressBack()
        driver.delayMs(1000)

        // TestAuthorizationException -------------------------------------------------------------
        driver.findComponent(On().id("TestAuthorizationException")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestAuthorizationException: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestAuthorizationException))

        driver.pressBack()
        driver.delayMs(1000)

        // TestAuthorizationRequest -------------------------------------------------------------
        driver.findComponent(On().id("TestAuthorizationRequest")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestAuthorizationRequest: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestAuthorizationRequest))

        driver.pressBack()
        driver.delayMs(1000)

        // TestAuthorizationResponse -------------------------------------------------------------
        driver.findComponent(On().id("TestAuthorizationResponse")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestAuthorizationResponse: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestAuthorizationResponse))

        driver.pressBack()
        driver.delayMs(1000)

        // TestAuthorizationServiceConfiguration -------------------------------------------------------------
        driver.findComponent(On().id("TestAuthorizationServiceConfiguration")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestAuthorizationServiceConfiguration: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestAuthorizationServiceConfiguration))

        driver.pressBack()
        driver.delayMs(1000)

        // TestAuthorizationServiceDiscovery -------------------------------------------------------------
        driver.findComponent(On().id("TestAuthorizationServiceDiscovery")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestAuthorizationServiceDiscovery: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestAuthorizationServiceDiscovery))

        driver.pressBack()
        driver.delayMs(1000)

        // TestEndSession -------------------------------------------------------------
        driver.findComponent(On().id("TestEndSession")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestEndSession: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestEndSession))

        driver.pressBack()
        driver.delayMs(1000)

        // TestIdToken -------------------------------------------------------------
        driver.findComponent(On().id("TestIdToken")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestIdToken: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestIdToken))

        driver.pressBack()
        driver.delayMs(1000)

        // TestRegistrationRequest -------------------------------------------------------------
        driver.findComponent(On().id("TestRegistrationRequest")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestRegistrationRequest: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestRegistrationRequest))

        driver.pressBack()
        driver.delayMs(1000)

        // TestRegistrationResponse -------------------------------------------------------------
        driver.findComponent(On().id("TestRegistrationResponse")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestRegistrationResponse: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestRegistrationResponse))

        driver.pressBack()
        driver.delayMs(1000)

        // TestTokenRequest -------------------------------------------------------------
        driver.findComponent(On().id("TestTokenRequest")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestTokenRequest: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestTokenRequest))

        driver.pressBack()
        driver.delayMs(1000)

        // TestTokenResponse -------------------------------------------------------------
        driver.findComponent(On().id("TestTokenResponse")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestTokenResponse: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestTokenResponse))

        driver.pressBack()
        driver.delayMs(1000)

        // TestURLEncoder -------------------------------------------------------------
        driver.findComponent(On().id("TestURLEncoder")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestURLEncoder: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestURLEncoder))

        driver.pressBack()
        driver.delayMs(1000)

        // TestUtilBase64 -------------------------------------------------------------
        driver.findComponent(On().id("TestUtilBase64")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestUtilBase64: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestUtilBase64))

        driver.pressBack()
        driver.delayMs(1000)

        // TestJsonUtils -------------------------------------------------------------
        driver.findComponent(On().id("TestJsonUtils")).click()
        driver.delayMs(800)
        driver.findComponent(On().id("testStart")).click()
        driver.delayMs(1000 * 5)

        var json_TestJsonUtils: String = driver.findComponent(On().id("testResultString")).getText().replace("\\", "")
        @Expect(getResult(json_TestJsonUtils))

        driver.pressBack()
        driver.delayMs(1000)
    }
    
    // 传入结果集字符串，所有结果均为true时才算通过
    func getResult(jsonStr: String): Bool {
        Hilog.error(666, "Test", "结果解析接收 ---------> ${jsonStr}")
    	var resultFlag: Bool = true
        var jsonObj: JsonObject = (JsonValue.fromStr(jsonStr) as JsonObject).getOrThrow()
        var fieldMap = jsonObj.getFields()
        var keys = fieldMap.keys()
        for (key in keys) {
            var value: Bool = fieldMap.get(key).getOrThrow().asBool().getValue()
            if (!value) {
            	resultFlag = false
            }
            Hilog.error(666, "Test", "----------> 执行方法：${key}, 执行结果：${value}")
        }

        return resultFlag
    }
}
