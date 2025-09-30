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
import ohos.resource_manager.*
import stdx.encoding.json.*

@Entry
@Component
class EntryView {
    @State
    var message: String = "Hello World"
    @State
    var requestMessage: String = "" // 请求数据显示
    @State
    var responseMessage: String = "" // 返回数据显示

    var configIsReady: Bool = true
    var clientId: String = ""
    var redirectUri: String = ""
    var responseType: String = ""
    var authorizationScope: String = ""
    var authorizationEndpointUri: String = ""
    var tokenEndpointUri: String = ""

    protected override func aboutToAppear() {
        // 授权流程中的真实数据，真机上验证
        initData()
    }

    func build() {
        Row {
            Column {
                // EndSessionResponse_EndSessionRequest -------------------------------------------------------------
                Button("EndSessionResponse_EndSessionRequest")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("EndSessionResponse_EndSessionRequest")
                    .onClick({evt => Router.push(url: "EndSessionResponse_EndSessionRequest")})
                // AuthorizationException -------------------------------------------------------------
                Button("AuthorizationExceptionTest")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("AuthorizationExceptionTest")
                    .onClick({evt => Router.push(url: "AuthorizationExceptionTest")})
                // TokenRequest -------------------------------------------------------------
                Button("TokenRequestTest")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("TokenRequestTest")
                    .onClick({evt => Router.push(url: "TokenRequestTest")})
                // TokenResponse -------------------------------------------------------------
                Button("TokenResponseTest")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("TokenResponseTest")
                    .onClick({evt => Router.push(url: "TokenResponseTest")})
                // IdToken -------------------------------------------------------------
                Button("IdTokenTest")
                    .width(100.percent)
                    .height(50)
                    .fontSize(18)
                    .margin(top: 10)
                    .id("IdTokenTest")
                    .onClick({evt => Router.push(url: "IdTokenTest")})
                // EndSessionResponse_EndSessionRequest2 -------------------------------------------------------------
                Button("EndSessionResponse_EndSessionRequest2")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("EndSessionResponse_EndSessionRequest2")
                    .onClick({evt => Router.push(url: "EndSessionResponse_EndSessionRequest2")})
                // AuthorizationRequestTest01 -------------------------------------------------------------
                Button("AuthorizationRequestTest01")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("AuthorizationRequestTest01")
                    .onClick({evt => Router.push(url: "AuthorizationRequestTest01")})
                // AuthorizationRequestTest02 -------------------------------------------------------------
                Button("AuthorizationRequestTest02")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("AuthorizationRequestTest02")
                    .onClick({evt => Router.push(url: "AuthorizationRequestTest02")})
                // AuthorizationResponseTest -------------------------------------------------------------
                Button("AuthorizationResponseTest01")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("AuthorizationResponseTest01")
                    .onClick({evt => Router.push(url: "AuthorizationResponseTest01")})
               // RegistrationRequestTest -------------------------------------------------------------
                Button("RegistrationRequestTest")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("RegistrationRequestTest")
                    .onClick({evt => Router.push(url: "RegistrationRequestTest")})
                // RegistrationResponseTest -------------------------------------------------------------
                Button("RegistrationResponseTest")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("RegistrationResponseTest")
                    .onClick({evt => Router.push(url: "RegistrationResponseTest")})
                // AuthStateTest01 -------------------------------------------------------------
                 Button("AuthStateTest01")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("AuthStateTest01")
                    .onClick({evt => Router.push(url: "AuthStateTest01")})
                // AuthorizationServiceConfigurationTest -------------------------------------------------------------

                Button("AuthorizationServiceConfigurationTest")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("AuthorizationServiceConfigurationTest")
                    .onClick({evt => Router.push(url: "AuthorizationServiceConfigurationTest")})
                // UtilBase64Test01 -------------------------------------------------------------
                Button("UtilBase64Test01")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("UtilBase64Test01")
                    .onClick({evt => Router.push(url: "UtilBase64Test01")})
                // JsonUtilsTest01 -------------------------------------------------------------
                Button("JsonUtilsTest01")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("JsonUtilsTest01")
                    .onClick({evt => Router.push(url: "JsonUtilsTest01")})
                // UtilURLEncoderTest01 -------------------------------------------------------------
                Button("UtilURLEncoderTest01")
                    .width(100.percent)
                    .height(50)
                    .fontSize(14)
                    .margin(top: 2)
                    .id("UtilURLEncoderTest01")
                    .onClick({evt => Router.push(url: "UtilURLEncoderTest01")})

            }.width(100.percent)
        }.height(100.percent)
    }

    private func initData() {
        let stageContext = Global.getCurrentStageContext()
        let resMgr = ResourceManager.getResourceManager(stageContext)
        // 读取auth_config.json文件
        var config = String.fromUtf8(resMgr.getRawFileContent("auth_config.json"))
        var configJson = JsonValue.fromStr(config).asObject()

        var client_id = configJson.get("client_id")
        if (client_id.isNone()) {
        	configIsReady = false
            requestMessage = "${requestMessage}client_id 字段无数据，请确认配置文件是否正确\n"
        } else {
            clientId = client_id.getOrThrow().asString().getValue()
        }
        var redirect_uri = configJson.get("redirect_uri")
        if (redirect_uri.isNone()) {
            configIsReady = false
            requestMessage = "${requestMessage}redirect_uri 字段无数据，请确认配置文件是否正确\n"
        } else {
            redirectUri = redirect_uri.getOrThrow().asString().getValue()
        }

        var response_type = configJson.get("response_type")
        if (response_type.isNone()) {
            configIsReady = false
            requestMessage = "${requestMessage}response_type 字段无数据，请确认配置文件是否正确\n"
        } else {
            responseType = response_type.getOrThrow().asString().getValue()
        }

        var authorization_endpoint_uri = configJson.get("authorization_endpoint_uri")
        if (authorization_endpoint_uri.isNone()) {
            configIsReady = false
            requestMessage = "${requestMessage}authorization_endpoint_uri 字段无数据，请确认配置文件是否正确\n"
        } else {
            authorizationEndpointUri = authorization_endpoint_uri.getOrThrow().asString().getValue()
        }
        var token_endpoint_uri = configJson.get("token_endpoint_uri")
        if (token_endpoint_uri.isNone()) {
            configIsReady = false
            requestMessage = "${requestMessage}token_endpoint_uri 字段无数据，请确认配置文件是否正确\n"
        } else {
            tokenEndpointUri = token_endpoint_uri.getOrThrow().asString().getValue()
        }

        TestValues.setConfiguration(authorizationEndpointUri, tokenEndpointUri)
    }
}
