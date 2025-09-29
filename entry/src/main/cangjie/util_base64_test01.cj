/**
 * Created on 2025/9/29
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import ohos.hilog.Hilog
import stdx.encoding.base64.toBase64String
import appauth.Base64Utils
import std.random.Random

@Entry
@Component
public class UtilBase64Test01 {

    @State @Watch[messageLog] // 结果显示，true为正确-符合预期，false为错误-不符合预期
    var resultMessage: String = ""

    func messageLog(): Unit {
    	Hilog.error(222, "UtilBase64Test01", resultMessage)
    }

    func build() {
        Column {
            Scroll() {
                Column() {

                    Button("testEncode01")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode01")
                        .onClick {
                            =>
                                var params=Array<UInt8>()
                                var re=Base64Utils.encode(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testEncode01 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode01 =====> false"
                                }
                        }

                    Button("testEncode02")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode02")
                        .onClick {
                            =>
                                var params=Array<UInt8>(10000, repeat:0)
                                var re=Base64Utils.encode(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testEncode02 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode02 =====> false"
                                }
                        }

                    Button("testEncode03")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode03")
                        .onClick {
                            =>
                                var params="hello & world".toArray()
                                var re=Base64Utils.encode(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testEncode03 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode03 =====> false"
                                }
                        }

                    Button("testEncode04")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode04")
                        .onClick {
                            =>
                                var params=Array<UInt8>(256, repeat:0)
                                for (i in 0..params.size){
                                    params[i]=UInt8(i)
                                }
                                var re=Base64Utils.encode(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testEncode04 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode04 =====> false"
                                }

                        }

                    Button("testEncode05")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testEncode05")
                        .onClick {
                            =>
                                var params="hello & world".toArray()
                                var re=Base64Utils.encode(Base64Utils.encode(params).toArray())
                                if (re == toBase64String(toBase64String(params).toArray())) {
                                	resultMessage = "方法:testEncode05 =====> true"
                                } else {
                                	resultMessage = "方法:testEncode05 =====> false"
                                }
                        }

                    Button("testBase64UtilsencodeUrlWithoutPadding01")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testBase64UtilsencodeUrlWithoutPadding01")
                        .onClick {
                            =>
                                var params=Array<UInt8>(10000, repeat:0)
                                var random=Random()
                                for (i in 0..10000){
                                     params[i]=random.nextUInt8()
                                }
                                var re=Base64Utils.encodeUrlWithoutPadding(params)
                                var exp_re=toBase64String(params).replace("+","-")
                                exp_re=exp_re.replace("/","_")
                                exp_re=exp_re.replace("=","")
                                if (re == exp_re) {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding01 =====> true"
                                } else {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding01 =====> false"
                                }

                        }

                    Button("testBase64UtilsencodeUrlWithoutPadding02")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testBase64UtilsencodeUrlWithoutPadding02")
                        .onClick {
                            =>
                                var params=Array<UInt8>()
                                var re=Base64Utils.encodeUrlWithoutPadding(params)
                                if (re == toBase64String(params)) {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding02 =====> true"
                                } else {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding02 =====> false"
                                }
                        }

                    Button("testBase64UtilsencodeUrlWithoutPadding03")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testBase64UtilsencodeUrlWithoutPadding03")
                        .onClick {
                            =>
                                var params=Array<UInt8>(10000, repeat:0)
                                var random=Random()
                                for (i in 0..9){
                                     params[i]=random.nextUInt8()
                                }
                                var re=Base64Utils.encodeUrlWithoutPadding(params)
                                var exp_re=toBase64String(params).replace("+","-")
                                exp_re=exp_re.replace("/","_")
                                exp_re=exp_re.replace("=","")
                                if (re == exp_re) {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding03 =====> true"
                                } else {
                                	resultMessage = "方法:testBase64UtilsencodeUrlWithoutPadding03 =====> false"
                                }
                        }
                }
            }
        }
    }
}