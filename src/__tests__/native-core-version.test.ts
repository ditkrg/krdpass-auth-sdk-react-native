import { readFileSync } from "node:fs";
import { resolve } from "node:path";

const source = (path: string): string =>
  readFileSync(resolve(__dirname, "../..", path), "utf8");

test("CocoaPods, SwiftPM and the Expo plugin pin the same iOS core", () => {
  const pins = [
    /s\.dependency 'KrdpassAuth', '([^']+)'/.exec(source("krdpass-auth-react-native.podspec")),
    /krdpass-auth-sdk-ios\.git", exact: "([^"]+)"/.exec(source("Package.swift")),
    /krdpass-auth-sdk-ios\.git', :tag => 'v([^']+)'/.exec(source("plugin/src/podfile.ts")),
  ].map((match) => match?.[1]);

  const { version } = JSON.parse(source("package.json"));
  expect(pins).toEqual([version, version, version]);
});
