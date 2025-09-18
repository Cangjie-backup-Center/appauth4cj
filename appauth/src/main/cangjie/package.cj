/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package appauth

extend<T> Option<T> {
    operator func ()(): T {
        this.getOrThrow()
    }
}
