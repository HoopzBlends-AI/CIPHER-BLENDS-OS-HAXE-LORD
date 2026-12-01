from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.request import Request, urlopen
from urllib.error import HTTPError, URLError
from pathlib import Path
import json, os
ROOT=Path(__file__).resolve().parent
OLLAMA=os.environ.get('OLLAMA_URL','http://127.0.0.1:11434').rstrip('/')
class Handler(BaseHTTPRequestHandler):
 def send_json(self,status,data):
  body=json.dumps(data).encode(); self.send_response(status); self.send_header('Content-Type','application/json'); self.send_header('Content-Length',str(len(body))); self.end_headers(); self.wfile.write(body)
 def do_GET(self):
  if self.path=='/api/health':
   try:
    with urlopen(OLLAMA+'/api/tags',timeout=3) as r: models=json.loads(r.read()).get('models',[])
    return self.send_json(200,{'ok':True,'models':[m.get('name') for m in models]})
   except Exception as e: return self.send_json(503,{'ok':False,'models':[],'error':str(e)})
  if self.path in ('/','/index.html'):
   b=(ROOT/'index.html').read_bytes(); self.send_response(200); self.send_header('Content-Type','text/html; charset=utf-8'); self.send_header('Content-Length',str(len(b))); self.end_headers(); return self.wfile.write(b)
  return self.send_json(404,{'error':'Not found'})
 def do_POST(self):
  if self.path!='/api/chat': return self.send_json(404,{'error':'Not found'})
  try:
   n=int(self.headers.get('Content-Length','0'))
   if n<2 or n>131072: return self.send_json(400,{'error':'Invalid request size'})
   d=json.loads(self.rfile.read(n)); model=str(d.get('model','')).strip(); messages=d.get('messages',[])
   if not model or not isinstance(messages,list) or not messages: return self.send_json(400,{'error':'Select a local model and enter a message'})
   safe=[{'role':m['role'],'content':str(m['content'])[:12000]} for m in messages[-24:] if m.get('role') in ('system','user','assistant') and isinstance(m.get('content'),str)]
   payload=json.dumps({'model':model,'messages':safe,'stream':False}).encode(); req=Request(OLLAMA+'/api/chat',data=payload,headers={'Content-Type':'application/json'},method='POST')
   with urlopen(req,timeout=180) as r: out=json.loads(r.read())
   return self.send_json(200,{'ok':True,'model':out.get('model',model),'response':out.get('message',{}).get('content','')})
  except HTTPError as e: return self.send_json(502,{'error':'Ollama error','detail':e.read().decode(errors='replace')[:1200]})
  except (URLError,TimeoutError) as e: return self.send_json(503,{'error':'Ollama is unavailable','detail':str(e)})
  except Exception as e: return self.send_json(500,{'error':'AJEH request failed','detail':str(e)})
if __name__=='__main__':
 print('AJEH local server: http://127.0.0.1:8765'); print('Ollama:',OLLAMA); ThreadingHTTPServer(('127.0.0.1',8765),Handler).serve_forever()
