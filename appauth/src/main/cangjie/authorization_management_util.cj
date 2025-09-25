/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth
import stdx.crypto.crypto.SecureRandom
import stdx.encoding.base64.toBase64String
import stdx.encoding.json.JsonObject
import stdx.encoding.json.JsonValue


public class AuthorizationManagementUtil {
    public static let STATE_LENGTH: Int64 = 16;
    public static let REQUEST_TYPE_AUTHORIZATION: String = "authorization";
    public static let REQUEST_TYPE_END_SESSION: String = "end_session";

    public static func generateRandomState(): String {
        let sr = SecureRandom()
        var random: Array<Byte> = Array<Byte>(STATE_LENGTH, repeat: 0)
        sr.nextBytes(random)
        return toBase64String(random)
    }

    public static func requestTypeFor(request: AuthorizationManagementRequest): ?String {
        return Option<String>.None
    }


    static func requestFrom(jsonStr: String, t: String): AuthorizationManagementRequest {

        let json = JsonValue.fromStr(jsonStr)

        throw IllegalArgumentException("No AuthorizationManagementRequest found matching to this json schema");
    }

    static func responseWith(request: AuthorizationManagementRequest, uri: AuthUri): AuthorizationManagementResponse {

       throw IllegalArgumentException("Malformed request or uri")
    }

    static func responseFrom(dataIntent: Intent): ?AuthorizationManagementResponse {

        throw IllegalArgumentException("Malformed intent")
    }
}