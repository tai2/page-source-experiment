import { remote } from "webdriverio";
import { getPageSource } from "./getPageSource.mjs";

const main = async () => {
  const driver = await remote({
    path: "/wd/hub",
    port: 4723,
    capabilities: {
      platformName: "iOS",
      "appium:automationName": "XCUITest",
      "appium:platformVersion": "26.1",
      "appium:deviceName": "iPhone 16 Pro",
      "appium:app": "./big-page-source-example.zip",
      "appium:newCommandTimeout": 60 * 20,
    },
  });

  try {
    const source = await getPageSource(driver, true);
    console.log(source);
  } catch (error) {
    console.log("Error occurred while getting page source:", String(error));
  }
};

main();
