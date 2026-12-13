
const test = require("node:test");
const assert = require("node:assert");
const getMessage = require("./message");

test("Application should return the correct message", () => {
    assert.strictEqual(
        getMessage(),
        "Hello! My CI/CD pipeline is working."
    );
});
