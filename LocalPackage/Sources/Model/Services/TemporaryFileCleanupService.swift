/*
 TemporaryFileCleanupService.swift
 Model

 Created by Takuto Nakamura on 2026/08/02.

*/

import DataSource
import Foundation

struct TemporaryFileCleanupService {
    private let fileManagerClient: FileManagerClient

    init(_ appDependencies: AppDependencies) {
        self.fileManagerClient = appDependencies.fileManagerClient
    }

    nonisolated func cleanUp() async throws -> TemporaryFileCleanupResult {
        let temporaryDirectory = fileManagerClient.temporaryDirectory()
        let contents = try fileManagerClient.contentsOfDirectory(
            temporaryDirectory,
            [.skipsSubdirectoryDescendants]
        )
        var result = TemporaryFileCleanupResult()
        for url in contents where url.deletingLastPathComponent().compare(with: temporaryDirectory) {
            let path = url.absoluteURL.path(percentEncoded: false)
            let attributes = try? fileManagerClient.attributesOfItem(path)
            let size = (attributes?[.size] as? UInt64) ?? .zero
            do {
                try fileManagerClient.removeItem(url)
                result.fileCount += 1
                result.byteCount += Int64(size)
            } catch {
                result.removalErrors.append(error)
            }
        }
        return result
    }
}
