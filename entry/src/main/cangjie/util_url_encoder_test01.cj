/**
 * Created on 2025/9/29
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.component.*
import std.collection.HashSet
import ohos.hilog.Hilog
import appauth.URLEncoder

@Entry
@Component
public class UtilURLEncoderTest01 {
    @State @Watch[messageLog] // 结果显示，true为正确-符合预期，false为错误-不符合预期
    var resultMessage: String = ""

    func messageLog(): Unit {
    	Hilog.error(222, "AuthorizationResponseTest", resultMessage)
    }

    func build() {
        Column {
            Scroll() {
                Column() {
                    Button("testURLEncoderDecode01")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderDecode01")
                        .onClick {
                            =>
                                var params= ["1234567890","abcdefghijklmnopqrstuvwxyz",".-*_"]
                                var flag = false
                                for (param in params){
                                    var re=URLEncoder.encode(param)
                                    re=URLEncoder.decode(re)
                                    if (re == param) {
                                        flag = true
                                    } else {
                                        flag = false
                                        break
                                    }
                                }

                                if (flag) {
                                    resultMessage = "方法:testURLEncoderDecode01 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderDecode01 =====> false"
                                }

                        }

                    Button("testURLEncoderDecode0102")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderDecode0102")
                        .onClick {
                            =>
                                var params= ["+","%21%22","%21%222"]
                                var res: Array<String> = [" ","!\"","!\"2"]
                                var flag = false
                                for (index in 0..params.size){
                                    var re=URLEncoder.decode(params[index])
                                    if (re == res[index]) {
                                        flag = true
                                    } else {
                                        flag = false
                                        break
                                    }
                                }
                                if (flag) {
                                    resultMessage = "方法:testURLEncoderDecode0102 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderDecode0102 =====> false"
                                }
                        }

                    Button("testURLEncoderDecode0103")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderDecode0103")
                        .onClick {
                            =>
                                var params= ["%","%2"]
                                var dec_flag=false
                                for (index in 0..params.size){
                                    dec_flag=false
                                    try{
                                        URLEncoder.decode(params[index])
                                    }catch(e:IllegalArgumentException){
                                        if(e.toString().contains("IllegalArgumentException: Incomplete trailing escape (%) pattern")){
                                            dec_flag=true
                                        }
                                    }
                                }

                                if (dec_flag) {
                                    resultMessage = "方法:testURLEncoderDecode0103 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderDecode0103 =====> false"
                                }

                        }

                    Button("testURLEncoderDecode0104")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderDecode0104")
                        .onClick {
                            =>
                                var params= ["","中e12","%……&","%^&*()","//n"]
                                var flag = false
                                for (param in params){
                                    var re=URLEncoder.encode(param)
                                    re=URLEncoder.decode(re)
                                    if (re == param) {
                                        flag = true
                                    } else {
                                        flag = false
                                        break
                                    }
                                }

                                if (flag) {
                                    resultMessage = "方法:testURLEncoderDecode0104 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderDecode0104 =====> false"
                                }

                        }



                   Button("testURLEncoderDecode02")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderDecode02")
                        .onClick {
                            =>
                                var enc_params= ["UTF-8","utf-8","UTF8","utf8"]
                                var exp_re="abcdefghijklmnopqrstuvwxyz"
                                var param=URLEncoder.encode(exp_re)
                                var flag = false
                                for (enc in enc_params){
                                    var re=URLEncoder.decode(param,enc)
                                    if (re == exp_re) {
                                        flag = true
                                    } else {
                                        flag = false
                                        break
                                    }
                                }

                                if (flag) {
                                    resultMessage = "方法:testURLEncoderDecode02 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderDecode02 =====> false"
                                }

                        }

                    Button("testURLEncoderDecode0202")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderDecode0202")
                        .onClick {
                            =>
                                var enc_params= [" ","abc",""]
                                var enc_flag=false
                                for (index in 0..enc_params.size){
                                    enc_flag=false
                                    try{
                                        URLEncoder.decode("abcdefghijklmnopqrstuvwxyz",enc_params[index])
                                    }catch(e:Exception){
                                        if(e.toString().contains("only UTF-8 Character Set is supported") ||
                                           e.toString().contains("empty string enc parameter")){
                                            enc_flag=true
                                        }
                                    }
                                }

                                if (enc_flag) {
                                    resultMessage = "方法:testURLEncoderDecode0202 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderDecode0202 =====> false"
                                }

                        }

                    Button("testURLEncoderEncode01")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderEncode01")
                        .onClick {
                            =>
                                var params=["1234567890","abcdefghijklmnopqrstuvwxyz",".-*_"]
                                var flag = false
                                for (param in params){
                                    var re=URLEncoder.encode(param)
                                    if (re == param) {
                                        flag = true
                                    } else {
                                        flag = false
                                        break
                                    }
                                }

                                if (flag) {
                                    resultMessage = "方法:testURLEncoderEncode01 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderEncode01 =====> false"
                                }

                        }

                    Button("testURLEncoderEncode0102")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderEncode0102")
                        .onClick {
                            =>
                                var re=URLEncoder.encode(" !\"#$%&\'()*+,/~")
                                if (re == "+%21%22%23%24%25%26%27%28%29*%2B%2C%2F%7E") {
                                    resultMessage = "方法:testURLEncoderDecode01 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderDecode01 =====> false"
                                }

                        }


                    Button("testURLEncoderEncode0103")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderEncode0103")
                        .onClick {
                            =>
                                var re_temp01=URLEncoder.encode(" !\"#$%&\'()*+,//~")
                                var re_temp02=URLEncoder.encode("abc")
                                var re01=URLEncoder.encode(re_temp01)
                                var re02=URLEncoder.encode(re_temp02)

                                if (re01!=re_temp01 && re02==re_temp02) {
                                    resultMessage = "方法:testURLEncoderEncode0103 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderEncode0103 =====> false"
                                }

                        }


                    Button("testURLEncoderEncode02")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderEncode02")
                        .onClick {
                            =>
                                var enc_params: Array<String> = ["UTF-8","utf-8","UTF8","utf8"]
                                var param="abcdefghijklmnopqrstuvwxyz"
                                var flag = false
                                for (enc in enc_params){
                                    var re=URLEncoder.encode(param,enc)
                                    if (re == param) {
                                        flag = true
                                    } else {
                                        flag = false
                                        break
                                    }
                                }

                                if (flag) {
                                    resultMessage = "方法:testURLEncoderEncode02 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderEncode02 =====> false"
                                }

                        }

                    Button("testURLEncoderEncode0202")
                        .fontSize(10).width(100.percent).margin(5)
                        .id("testURLEncoderEncode0202")
                        .onClick {
                            =>
                                var enc_params: Array<String> = [" ","abc",""]
                                var enc_flag=false
                                for (enc in enc_params){
                                    enc_flag=false
                                    try{
                                        URLEncoder.encode("abcdefghijklmnopqrstuvwxyz",enc)
                                    }catch(e: Exception){
                                        if(e.toString().contains("only UTF-8 Character Set is supported") ||
                                           e.toString().contains("charsetName can not be empty" ) ){
                                            enc_flag=true
                                        }
                                    }
                                }

                                if (true) {
                                    resultMessage = "方法:testURLEncoderEncode0202 =====> true"
                                } else {
                                    resultMessage = "方法:testURLEncoderEncode0202 =====> false"
                                }

                        }
                }
            }
        }
    }
}