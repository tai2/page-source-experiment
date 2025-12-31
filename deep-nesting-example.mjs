import { remote } from "webdriverio";
import { getPageSource } from "./getPageSource.mjs";

const findElement = async (driver, selector) => {
  try {
    const element = await driver.$(selector);
    console.log(`Element ${selector} found:`, await element.getText());
  } catch (error) {
    console.log(`Element ${selector} not found:`, String(error));
  }
};

const main = async () => {
  const driver = await remote({
    path: "/wd/hub",
    port: 4723,
    capabilities: {
      platformName: "iOS",
      "appium:automationName": "XCUITest",
      "appium:platformVersion": "26.1",
      "appium:deviceName": "iPhone 16 Pro",
      "appium:app": "./deep-nesting-example.zip",
      "appium:newCommandTimeout": 60 * 20,
      "appium:settings[snapshotMaxDepth]": 50, // snapshotMaxDepth affects the result
    },
  });

  const source = await getPageSource(driver, true);
  console.log(source);

  await findElement(driver, "~level-40");
  await findElement(driver, "~level-41");
};

main();
