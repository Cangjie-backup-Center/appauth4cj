package ohos_app_cangjie_entry_test.LLT

import std.unittest.*
import std.unittest.common.*
import std.unittest.testmacro.*
import ohos.ui_test.*
import appauth.*
@Test
class TestExample {
    @TestCase
    func testLevel0(): Unit {
        let driver = Driver.create()
        driver.findComponent(On().id("EndSessionResponse_EndSessionRequest")).click()
        driver.delayMs(1500)

        driver.findComponent(On().id("state_None")).click()
        driver.delayMs(1500)
        driver.findComponent(On().id("EndSessionResponse_test1")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionResponse_test2")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("tt")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionRequest_test1")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionRequest_test2")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionRequest_test3")).click()
        driver.delayMs(1500)

                driver.findComponent(On().id("EndSessionRequest_test4")).click()
        driver.delayMs(1500)
                driver.findComponent(On().id("EndSessionRequest_test5")).click()
        driver.delayMs(1500)
                        driver.findComponent(On().id("EndSessionRequest_test6")).click()
        driver.delayMs(1500)
                        driver.findComponent(On().id("EndSessionRequest_test7")).click()
        driver.delayMs(1500)
                        driver.findComponent(On().id("EndSessionRequest_test8")).click()

        driver.delayMs(1500)

        driver.pressBack()
        driver.delayMs(1500)

        driver.findComponent(On().id("EndSessionResponse_EndSessionRequest2")).click()
        driver.delayMs(1500)

                        driver.findComponent(On().id("EndSessionRequest_test9")).click()
        driver.delayMs(1500)

                                driver.findComponent(On().id("EndSessionRequest_test10")).click()
        driver.delayMs(1500)

                                        driver.findComponent(On().id("EndSessionRequest_test11")).click()
        driver.delayMs(1500)

                                        driver.findComponent(On().id("EndSessionRequest_test12")).click()
        driver.delayMs(1500)
                                        driver.findComponent(On().id("EndSessionResponse_test13")).click()
        driver.delayMs(1500)
                                        driver.findComponent(On().id("EndSessionResponse_test14")).click()
        driver.delayMs(1500)
                                        driver.findComponent(On().id("EndSessionRequest_test15")).click()
        driver.delayMs(1500)
    }
}
