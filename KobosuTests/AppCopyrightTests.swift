//
//  AppCopyrightTests.swift
//  KobosuTests
//
//  設定に出す著作権表示の文字を確かめる。
//

import Foundation
@testable import Kobosu
import Testing

struct AppCopyrightTests {
    @Test
    func noticeIsFixed() {
        #expect(AppCopyright.notice == "© 2026 Takumi Muraishi")
    }

    /// 説明は String Catalog に ja / en の両方がある
    @Test
    func descriptionIsLocalized() {
        let japanese = Self.localized(AppCopyright.description, language: "ja")
        let english = Self.localized(AppCopyright.description, language: "en")
        #expect(japanese == "このアプリのプログラム・絵・文章は、著作権で保護されています。許可なく複製・改変・再配布することはできません。")
        #expect(english == """
            The program, artwork, and text of this app are protected by copyright. \
            They may not be copied, modified, or redistributed without permission.
            """)
    }

    /// App Store の著作権表示（AppStore/metadata/shared.json の copyright）を書いたら、アプリ内の表示と同じであること。
    /// いまのメタデータの仕組み（Tools/upload_metadata.py）は copyright を扱わないため、shared.json には書いていない。書いていなければ確かめない
    @Test
    func noticeMatchesAppStoreMetadataIfPresent() throws {
        // このファイルの場所からリポジトリの直下をたどる。ソースの無い環境では確かめない
        let metadataURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("AppStore/metadata/shared.json")
        guard FileManager.default.fileExists(atPath: metadataURL.path) else {
            return
        }
        let object = try JSONSerialization.jsonObject(with: Data(contentsOf: metadataURL))
        let metadata = try #require(object as? [String: Any])
        if let copyright = metadata["copyright"] as? String {
            #expect(copyright == AppCopyright.notice)
        }
    }

    private static func localized(_ resource: LocalizedStringResource, language: String) -> String {
        var resource = resource
        resource.locale = Locale(identifier: language)
        return String(localized: resource)
    }
}
