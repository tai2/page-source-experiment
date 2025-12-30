export const getPageSource = async (driver, optimization) => {
  if (optimization) {
    return await driver.executeScript("mobile: source", [
      // Excluding "visible" attribute would speed up the retrieval.
      { format: "xml", excludedAttributes: ["visible"] },
    ]);
  }

  return await driver.getPageSource();
};
