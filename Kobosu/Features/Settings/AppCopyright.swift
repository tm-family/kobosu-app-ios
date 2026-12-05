//
//  AppCopyright.swift
//  Kobosu
//
//  このアプリの著作権表示。設定の「このアプリについて」（一覧のいちばん下）の footer に出す。
//  App Store の著作権表示（AppStore/metadata/shared.json の copyright）を書くときは、ここと同じ文字にする。
//

import Foundation

nonisolated enum AppCopyright {
    /// 著作権表示（年は LICENSE の 1 行目の年。リリースのたびに変えなくてよい）。決まった書き方なので訳さない
    static let notice = "© 2026 Takumi Muraishi"
    /// 著作権表示の下に出す説明（String Catalog で ja / en を用意する）
    static let description: LocalizedStringResource = "このアプリのプログラム・絵・文章は、著作権で保護されています。許可なく複製・改変・再配布することはできません。"
}
