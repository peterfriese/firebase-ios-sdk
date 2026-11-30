// Copyright 2026 Google LLC
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

#if compiler(>=6.4) && (FoundationModelsFake || canImport(FoundationModels))
  #if canImport(FoundationNetworking)
    public import Foundation
    public import FoundationNetworking
  #else
    public import Foundation
  #endif
  private import GeminiAPIClient

  @available(iOS 27.0, macOS 27.0, watchOS 27.0, visionOS 27.0, *)
  @available(tvOS, unavailable)
  public extension GeminiLanguageModel {
    /// Shared default ephemeral session configuration so repeated direct-API initializations
    /// without a custom `URLSessionConfiguration` produce equal `Executor.Configuration` keys
    /// and reuse the same cached `URLSession` / HTTP/2 connection pool.
    private static let defaultDirectAPISessionConfiguration: URLSessionConfiguration = .ephemeral

    /// Creates a `GeminiLanguageModel` configured for direct Gemini Developer API access
    /// using a user-supplied API key (BYOK) — intended for CLIs, developer tools, and servers.
    ///
    /// - Parameters:
    ///   - name: The Gemini model ID (for example, `"gemini-4-neon"` or `"gemini-4-carbon"`).
    ///   - apiKey: The Gemini Developer API key sent via the `x-goog-api-key` header.
    ///   - host: API host name. Defaults to `"generativelanguage.googleapis.com"`.
    ///   - apiVersion: API version path segment. Defaults to `"v1beta"`.
    ///   - configuration: Optional `URLSessionConfiguration`. Defaults to a shared `.ephemeral` instance.
    ///   - maximumToolCallingTurns: Maximum tool-calling turns allowed per prompt. Defaults to `10`.
    init(
      name: String,
      apiKey: String,
      host: String = "generativelanguage.googleapis.com",
      apiVersion: String = "v1beta",
      configuration: URLSessionConfiguration? = nil,
      maximumToolCallingTurns: Int = 10
    ) {
      self.init(
        modelResource: ModelResource(
          modelID: name,
          urlResourceName: "models/\(name)",
          payloadResourceName: "models/\(name)"
        ),
        endpointConfiguration: EndpointConfiguration(
          host: host,
          apiVersion: apiVersion
        ),
        staticHeaders: ["x-goog-api-key": apiKey],
        configuration: configuration ?? Self.defaultDirectAPISessionConfiguration,
        maximumToolCallingTurns: maximumToolCallingTurns
      )
    }
  }
#endif // compiler(>=6.4) && (FoundationModelsFake || canImport(FoundationModels))
