#!/usr/bin/env python3
"""Compile the native launch screen with this build's version and environment."""

import os
from pathlib import Path
import plistlib
import shutil
import subprocess
import xml.etree.ElementTree as ET

from app_environment import AppEnvironment, app_environment


def prepare_storyboard(project: Path, generated: Path, label: str) -> None:
    tree = ET.parse(project / "Runner/Base.lproj/LaunchScreen.storyboard")
    document = tree.getroot()
    view = document.find(".//viewController/view")
    if view is None:
        raise ValueError("Native splash storyboard has no root view")
    subviews = view.find("subviews")
    constraints = view.find("constraints")
    if subviews is None or constraints is None:
        raise ValueError("Native splash storyboard must use Auto Layout")

    footer = ET.parse(project / "Runner/SplashLabel.xml").getroot()
    footer.set("text", label)
    subviews.append(footer)
    footer_id = footer.attrib["id"]
    view_id = view.attrib["id"]

    safe_area = view.find("viewLayoutGuide[@key='safeArea']")
    if safe_area is None:
        safe_area = ET.SubElement(
            view, "viewLayoutGuide", {"key": "safeArea", "id": "SFA-vw-snf"}
        )
    document.set("useSafeAreas", "YES")
    dependencies = document.find("dependencies")
    if dependencies is not None:
        for capability in ("Safe area layout guides", "Named colors"):
            if not any(item.get("name") == capability for item in dependencies):
                ET.SubElement(dependencies, "capability", {
                    "name": capability, "minToolsVersion": "9.0"
                })

    for identifier, attributes in (
        ("SVC-cx-snf", {
            "firstItem": footer_id, "firstAttribute": "centerX",
            "secondItem": view_id, "secondAttribute": "centerX"
        }),
        ("SVB-bt-snf", {
            "firstItem": footer_id, "firstAttribute": "bottom",
            "secondItem": safe_area.attrib["id"],
            "secondAttribute": "bottom", "constant": "-24"
        }),
        ("SVL-ld-snf", {
            "firstItem": footer_id, "firstAttribute": "leading",
            "relation": "greaterThanOrEqual", "secondItem": view_id,
            "secondAttribute": "leading", "constant": "24"
        }),
        ("SVR-tr-snf", {
            "firstItem": footer_id, "firstAttribute": "trailing",
            "relation": "lessThanOrEqual", "secondItem": view_id,
            "secondAttribute": "trailing", "constant": "-24"
        }),
    ):
        ET.SubElement(constraints, "constraint", {"id": identifier, **attributes})

    resources = document.find("resources")
    if resources is None:
        resources = ET.SubElement(document, "resources")
    named_color = ET.SubElement(resources, "namedColor", {"name": "SplashLabel"})
    # Light fallback for Interface Builder; the asset supplies both appearances.
    ET.SubElement(named_color, "color", {
        "red": str(0x64 / 255), "green": str(0x75 / 255),
        "blue": str(0x80 / 255), "alpha": "1",
        "colorSpace": "custom", "customColorSpace": "sRGB"
    })
    tree.write(generated, encoding="utf-8", xml_declaration=True)


def main() -> None:
    project = Path(os.environ["PROJECT_DIR"])
    product = Path(os.environ["TARGET_BUILD_DIR"])
    with (product / os.environ["INFOPLIST_PATH"]).open("rb") as source:
        info = plistlib.load(source)
    version = info.get("CFBundleShortVersionString")
    if not isinstance(version, str) or not version:
        raise ValueError("Native splash requires CFBundleShortVersionString")
    label = f"{version} · DEV" if app_environment() == AppEnvironment.DEV else version

    derived = Path(os.environ["DERIVED_FILE_DIR"]) / "SenfySplash"
    derived.mkdir(parents=True, exist_ok=True)
    storyboard = derived / "LaunchScreen.storyboard"
    compiled = derived / "LaunchScreen.storyboardc"
    prepare_storyboard(project, storyboard, label)
    if compiled.exists():
        shutil.rmtree(compiled)
    subprocess.run([
        "xcrun", "ibtool", "--compile", str(compiled), str(storyboard),
        "--minimum-deployment-target", os.environ["IPHONEOS_DEPLOYMENT_TARGET"],
        "--target-device", "iphone", "--target-device", "ipad",
        "--module", os.environ["PRODUCT_MODULE_NAME"],
    ], check=True)

    destination = (
        product / os.environ["UNLOCALIZED_RESOURCES_FOLDER_PATH"]
        / "Base.lproj/LaunchScreen.storyboardc"
    )
    destination.parent.mkdir(parents=True, exist_ok=True)
    if destination.exists():
        shutil.rmtree(destination)
    shutil.copytree(compiled, destination)


if __name__ == "__main__":
    main()
