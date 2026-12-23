const http = require('node:http');

const server = http.createServer((request, response) => {
  response.writeHead(request.url === '/healthz' ? 200 : 404);
  response.end(request.url === '/healthz' ? 'ok' : 'not found');
});

server.listen(8080, '0.0.0.0');
process.on('SIGTERM', () => server.close());
