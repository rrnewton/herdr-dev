/**
 * Entry point for herdr.
 *
 * This is a minimal starter module that exercises the strict type-checking
 * configured in tsconfig.json. Replace it with real code as the project grows.
 */

export interface Greeting {
  readonly name: string;
}

/** Build a greeting message for the given recipient. */
export function greet({ name }: Greeting): string {
  return `Hello, ${name}!`;
}

function main(): void {
  const message = greet({ name: "herdr" });
  console.log(message);
}

// Only run when executed directly, not when imported.
if (require.main === module) {
  main();
}
