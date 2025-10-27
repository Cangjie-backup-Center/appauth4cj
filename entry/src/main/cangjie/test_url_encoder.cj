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
public class TestURLEncoder {

    // 存放每个用例的执行结果
    var testResultMap: HashMap<String, Bool> = HashMap<String, Bool>()

    @State
    var testResultString: String = ""

    // 用例执行方法
    func testMainFunc(): Unit {
        test01_URLEncoderDecode01()
        test02_URLEncoderDecode0102()
        test03_URLEncoderDecode0103()
        test04_URLEncoderDecode0104()
        test05_URLEncoderDecode02()
        test06_URLEncoderDecode0202()
        test07_URLEncoderEncode01()
        test08_URLEncoderEncode0102()
        test09_URLEncoderEncode0103()
        test10_URLEncoderEncode02()
        test11_URLEncoderEncode0202()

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

    func test01_URLEncoderDecode01(): Unit {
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

        testResultMap.add("test01_URLEncoderDecode01", flag)
    }

    func test02_URLEncoderDecode0102(): Unit {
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
        testResultMap.add("test02_URLEncoderDecode0102", flag)
    }

    func test03_URLEncoderDecode0103(): Unit {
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

        testResultMap.add("test03_URLEncoderDecode0103", dec_flag)
    }

    func test04_URLEncoderDecode0104(): Unit {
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

        testResultMap.add("test04_URLEncoderDecode0104", flag)
    }

    func test05_URLEncoderDecode02(): Unit {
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

        testResultMap.add("test05_URLEncoderDecode02", flag)
    }

    func test06_URLEncoderDecode0202(): Unit {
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

        testResultMap.add("test06_URLEncoderDecode0202", enc_flag)
    }

    func test07_URLEncoderEncode01(): Unit {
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
        testResultMap.add("test07_URLEncoderEncode01", flag)
    }

    func test08_URLEncoderEncode0102(): Unit {
        var re=URLEncoder.encode(" !\"#$%&\'()*+,/~")

        testResultMap.add("test08_URLEncoderEncode0102", re == "+%21%22%23%24%25%26%27%28%29*%2B%2C%2F%7E")
    }

    func test09_URLEncoderEncode0103(): Unit {
        var re_temp01=URLEncoder.encode(" !\"#$%&\'()*+,//~")
        var re_temp02=URLEncoder.encode("abc")
        var re01=URLEncoder.encode(re_temp01)
        var re02=URLEncoder.encode(re_temp02)

        testResultMap.add("test09_URLEncoderEncode0103_1", re01 != re_temp01)
        testResultMap.add("test09_URLEncoderEncode0103_2", re02 == re_temp02)
    }

    func test10_URLEncoderEncode02(): Unit {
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
        testResultMap.add("test10_URLEncoderEncode02", flag)
    }

    func test11_URLEncoderEncode0202(): Unit {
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
        testResultMap.add("test11_URLEncoderEncode0202", enc_flag)
    }
}