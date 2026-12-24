import { describe, expect, it } from "vitest";
import { add } from "../src/math.js";

describe("BasicAddition", () => {
  it("adds 2 and 3", () => {
    expect(add(2, 3)).toBe(5);
  });

  it("adds -2 and 3", () => {
    expect(add(-2, 3)).toBe(1);
  });
});
