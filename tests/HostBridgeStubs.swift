import Foundation

func dm_clear_cloud_saves() {}
func dm_store_cloud_saves(_ url: URL) -> Bool { false }
func dm_cloud_saves_path(_ stale: UnsafeMutablePointer<ObjCBool>) -> String? { nil }
