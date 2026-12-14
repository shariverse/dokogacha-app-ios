//
//  AppCopyrightTests.swift
//  DokogachaTests
//

@testable import Dokogacha
import Foundation
import Testing

/// S-15 設定に出す著作権表示（`AppCopyright`）が、リポジトリの `LICENSE`・README と食い違わないこと。
struct AppCopyrightTests {
    /// 説明文の catalog のキー（`SettingsView` の `copyrightNotice`）
    private static let explanationKey = "このアプリのプログラム・絵・文章は、著作権で保護されています。許可なく複製・改変・再配布することはできません。"

    @Test("表示は © と年と名義だけで、訳さない")
    func notice() {
        #expect(AppCopyright.notice == "© 2026 Takumi Muraishi")
    }

    @Test("LICENSE の 1 行目と同じ年と名義")
    func matchesLicense() throws {
        let license = try String(contentsOf: UniversalLinksConfigTests.repositoryRoot.appending(path: "LICENSE"), encoding: .utf8)
        let firstLine = try #require(license.split(separator: "\n").first)
        let expected = AppCopyright.notice.replacingOccurrences(of: "©", with: "Copyright (c)") + ". All rights reserved."
        #expect(String(firstLine) == expected)
    }

    @Test("README の License の節と同じ表示")
    func matchesReadme() throws {
        let readme = try String(contentsOf: UniversalLinksConfigTests.repositoryRoot.appending(path: "README.md"), encoding: .utf8)
        #expect(readme.contains("\(AppCopyright.notice). All rights reserved."))
    }

    @Test("説明文が文字列のカタログに入っている")
    func explanationIsInCatalog() throws {
        let url = UniversalLinksConfigTests.repositoryRoot.appending(path: "Dokogacha/Resources/Localizable.xcstrings")
        let catalog = try #require(try JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any])
        let strings = try #require(catalog["strings"] as? [String: Any])
        #expect(strings[Self.explanationKey] != nil)
    }
}
