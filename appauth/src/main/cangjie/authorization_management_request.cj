/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth
import stdx.encoding.json.JsonObject

public interface AuthorizationManagementRequest {
    func jsonSerialize(): JsonObject
    func jsonSerializeString(): String
    func getState(): String
    func toUri(): AuthUri
}