/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth
import std.collection.Map

public interface ClientAuthentication {
    func getRequestHeaders(clientId: String): Map<String, String>
    func getRequestParameters(clientId: String): Map<String, String>
}