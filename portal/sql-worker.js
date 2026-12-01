'use strict';
// Only receives fixture SQL and learner SQL, never account state.
let engine;
const CDN='https://cdn.jsdelivr.net/npm/sql.js@1.13.0/dist/';
self.onmessage=async ({data})=>{
 let db,stmt;
 try{
  if(!engine){importScripts(CDN+'sql-wasm.js');engine=await initSqlJs({locateFile:f=>CDN+f});}
  const {sql,setup}=data;
  if(data.inspect===true){
   db=new engine.Database();db.run(setup);db.run('PRAGMA query_only=ON;');
   const names=db.exec("SELECT name FROM sqlite_schema WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY rowid")[0]?.values||[];
   const tables=names.map(([name])=>{const q='"'+name.replaceAll('"','""')+'"';const fields=db.exec('PRAGMA table_info('+q+')')[0]?.values||[];const foreign=db.exec('PRAGMA foreign_key_list('+q+')')[0]?.values||[];const result=db.exec('SELECT * FROM '+q+' LIMIT 1001')[0];return {name,fields:fields.map(([cid,col,type,required,def,pk])=>[col,type||'Unspecified',[pk?'PK '+pk:'',required?'NOT NULL':'',def!==null?'DEFAULT '+def:'',...foreign.filter(x=>x[3]===col).map(x=>'FK → '+x[2]+'.'+x[4])].filter(Boolean).join(' · ')||'—']),columns:fields.map(x=>x[1]),rows:(result?.values||[]).slice(0,1000),truncated:(result?.values||[]).length>1000};});
   self.postMessage({ok:true,tables});return;
  }
  if(typeof sql!=='string'||sql.length>20000||!sql.trim())throw Error('Enter a query of at most 20,000 characters.');
  db=new engine.Database();db.run(setup);db.run('PRAGMA query_only=ON;');
  // SQL.js iterates actual parsed statements, including comments and quoted semicolons.
  const iterator=db.iterateStatements(sql);
  let count=0,columns=[],rows=[];
  for(const s of iterator){stmt=s;count++;if(count>1)throw Error('Submit exactly one SQL statement.');
   // Only read queries are supported in this pilot; query_only is an additional guard.
   if(!/^\s*(?:(?:--[^\n]*(?:\n|$)|\/\*[\s\S]*?\*\/)\s*)*(?:SELECT|WITH)\b/i.test(s.getSQL()))throw Error('Only SELECT or WITH queries are supported.');
   columns=s.getColumnNames();if(!columns.length)throw Error('Expected a result-producing query.');
   while(s.step()){if(rows.length>=1000)throw Error('Result exceeds the 1,000-row limit.');rows.push(s.get());}
   stmt=null;
  }
  if(count!==1)throw Error('Submit one SQL query.');
  self.postMessage({ok:true,columns,rows});
 }catch(e){self.postMessage({ok:false,error:String(e.message||e)});}
 finally{try{stmt?.free();}catch{}try{db?.close();}catch{}}
};
