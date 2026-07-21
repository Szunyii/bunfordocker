Bun.serve({
  port: 3000,
  fetch(req) {
    return new Response("Hello World from first docker sdfs again");
  },
});
