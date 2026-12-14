//
//  AppCopyright.swift
//  Dokogacha
//

import Foundation

/// このアプリの著作権表示（S-15 設定の「利用規約・プライバシーポリシー・ライセンス・バージョン」のカードの下に出す）。
///
/// 年と名義はリポジトリの `LICENSE` の 1 行目と同じにする（`AppCopyrightTests` で確かめる）。
/// App Store Connect の「著作権」の欄に入れるときも、これと同じ文字にする。
nonisolated enum AppCopyright {
    /// 著作権表示（© と年、名義）。訳さない。
    static let notice = "© 2026 Takumi Muraishi"
}
