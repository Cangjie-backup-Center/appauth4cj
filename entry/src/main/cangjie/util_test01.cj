/**
 * Created on 2025/9/29
 */
package ohos_app_cangjie_entry


import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog

@Entry
@Component
public class UtilTest01 {

    @State @Watch[messageLog] // 结果显示，true为正确-符合预期，false为错误-不符合预期
    var resultMessage: String = ""

    func messageLog(): Unit {
    	Hilog.error(222, "AuthorizationResponseTest", resultMessage)
    }

    func build() {
        Column {
            Scroll() {
                Column() {

                }
            }
        }
    }
}