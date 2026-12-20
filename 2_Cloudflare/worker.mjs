import payload from '../1_GitHub/MASTERASHAN SUCK MY DICK.lua';

const FILE = 'MASTERASHAN SUCK MY DICK.lua';

export default {
  async fetch(request) {
    const url = new URL(request.url);
    const headers = {
      'Content-Type': 'text/plain; charset=utf-8',
      'Cache-Control': 'no-store',
      'Access-Control-Allow-Origin': '*',
    };
    if (request.method === 'GET' && url.pathname === '/health') {
      return Response.json({ ok: true, payload: FILE, type: 'character' });
    }
    if (request.method === 'GET' && url.pathname === '/' + FILE) {
      return new Response(payload, { headers });
    }
    if (request.method === 'POST' && url.pathname === '/') {
      const form = await request.formData().catch(() => null);
      const keyPath = form ? String(form.get('key_path') || '') : '';
      if (keyPath === FILE) {
        return new Response(payload, { headers });
      }
      return new Response('Not found', { status: 404 });
    }
    return new Response('Not found', { status: 404 });
  },
};
