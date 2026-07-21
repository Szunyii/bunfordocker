Bun.serve({
  port: 3003,
  fetch(req) {
    return new Response("Hello World from first docker sdfs again and test");
  },
});
