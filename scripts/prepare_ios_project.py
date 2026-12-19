#!/usr/bin/env python3
"""Set iOS privacy/background declarations required by MD3Music's core features."""
from pathlib import Path
import plistlib

plist_path = Path(__file__).resolve().parents[1] / "ios" / "Runner" / "Info.plist"
if not plist_path.is_file():
    raise SystemExit(f"Flutter iOS project is missing: {plist_path}")
with plist_path.open("rb") as stream:
    data = plistlib.load(stream)

data["CFBundleDisplayName"] = "MD3Music"
data["NSLocalNetworkUsageDescription"] = (
    "用于在本机运行音乐 API 服务，并发现及连接你选择的家庭网络播放设备。"
)
data["NSMicrophoneUsageDescription"] = "用于你主动使用的语音搜索功能。"
data["NSPhotoLibraryUsageDescription"] = "用于导入你选择的歌单截图或图片。"
data["NSPhotoLibraryAddUsageDescription"] = "用于保存你主动选择导出的图片。"
data["NSCameraUsageDescription"] = "仅在你主动选择拍摄图片时使用相机。"
background_modes = set(data.get("UIBackgroundModes", []))
background_modes.add("audio")
data["UIBackgroundModes"] = sorted(background_modes)
ats = data.setdefault("NSAppTransportSecurity", {})
ats["NSAllowsLocalNetworking"] = True
# iOS AVPlayer media only: allow HTTP stream URLs returned by legacy CDN nodes.
# This does not enable arbitrary cleartext requests for the app's API traffic.
ats["NSAllowsArbitraryLoadsInMedia"] = True
with plist_path.open("wb") as stream:
    plistlib.dump(data, stream, sort_keys=False)
print(f"Updated iOS privacy/background settings: {plist_path}")
