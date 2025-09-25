package ohos_app_cangjie_entry

internal import ohos.base.LengthProp
internal import ohos.component.Column
internal import ohos.component.Row
internal import ohos.component.Text
internal import ohos.component.CustomView
internal import ohos.component.CJEntry
internal import ohos.component.loadNativeView
internal import ohos.component.FontWeight
internal import ohos.state_manage.SubscriberManager
internal import ohos.state_manage.ObservedProperty
internal import ohos.state_manage.LocalStorage
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.component.Button
import ohos.router.Router

@Entry
@Component
class EntryView {
    @State
    var message: String = "Hello World"

    func build() {
        Row {
            Column {
                    Button("EndSessionResponse_EndSessionRequest").width(100.percent).height(50).fontSize(18).margin(top: 10).id("EndSessionResponse_EndSessionRequest").onClick({evt =>Router.push(url:"EndSessionResponse_EndSessionRequest")})
                    Button("EndSessionResponse_EndSessionRequest2").width(100.percent).height(50).fontSize(18).margin(top: 10).id("EndSessionResponse_EndSessionRequest2").onClick({evt =>Router.push(url:"EndSessionResponse_EndSessionRequest2")})

            }.width(100.percent)
        }.height(100.percent)
    }
}
