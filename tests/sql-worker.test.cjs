const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const initSqlJs = require('sql.js');
const p = JSON.parse(fs.readFileSync('portal/data/practice/PNP-P001.json','utf8'));
const source = fs.readFileSync('portal/sql-worker.js','utf8');
(async()=>{
 const engine=await initSqlJs();
 let response;
 const context=vm.createContext({self:{postMessage:r=>{response=r;}},importScripts:()=>{},initSqlJs:async()=>engine});
 vm.runInContext(source,context);
 async function run(sql,setup=p.fixtures[0].setup){
  response=undefined;
  await context.self.onmessage({data:{sql,setup}});
  assert.ok(response);
  return JSON.parse(JSON.stringify(response));
 }
 for(const f of p.fixtures){
  const r=await run(p.solution,f.setup);
  assert.equal(r.ok,true,JSON.stringify(r));
  assert.deepEqual(r.columns,p.columns);
  assert.deepEqual(r.rows,f.expected);
  console.log('PASS fixture:',f.name);
 }
 for(const sql of ['SELECT Brand FROM Products','SELECT DISTINCT Brand FROM Products WHERE Brand IS NOT NULL ORDER BY Brand','SELECT DISTINCT TRIM(Brand) AS Brand FROM Products WHERE NULLIF(TRIM(Brand),\'\') IS NOT NULL ORDER BY Brand DESC']){
  const r=await run(sql);assert.equal(r.ok,true);assert.notDeepEqual(r.rows,p.fixtures[0].expected);console.log('PASS mismatch:',sql);
 }
 for(const sql of ['DELETE FROM Products','WITH x AS (SELECT 1) DELETE FROM Products RETURNING Brand','SELECT * FROM Missing','SELECT 1; SELECT 2;','PRAGMA query_only=OFF','-- comment only','SELECT '+ ' '.repeat(20001)+'1','WITH RECURSIVE n(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM n WHERE x<1001) SELECT x FROM n']){
  const r=await run(sql);assert.equal(r.ok,false,sql.slice(0,100));console.log('PASS rejection:',r.error);
 }
 const quoted=await run("SELECT 'a;b' AS value; -- trailing comment");
 assert.equal(quoted.ok,true);assert.deepEqual(quoted.rows,[['a;b']]);
 const article=JSON.parse(fs.readFileSync('portal/data/practice/BC-01-011.json','utf8'));
 for(const f of article.fixtures){const r=await run(article.solution,f.setup);assert.equal(r.ok,true,JSON.stringify(r));assert.deepEqual(r.columns,article.columns);assert.deepEqual(r.rows,f.expected);console.log('PASS Article Views:',f.name);}
 for(const id of fs.readdirSync('portal/data/practice').filter(f=>f.endsWith('.json')).map(f=>f.slice(0,-5)).filter(id=>!['PNP-P001','BC-01-011'].includes(id)).sort()){
 const pack=JSON.parse(fs.readFileSync('portal/data/practice/'+id+'.json','utf8'));
 for(const f of pack.fixtures){const r=await run(pack.solution,f.setup);assert.equal(r.ok,true,JSON.stringify(r));assert.deepEqual(r.columns,pack.columns);const norm=rows=>pack.ordered?rows:rows.map(x=>JSON.stringify(x)).sort();assert.deepEqual(norm(r.rows),norm(f.expected));console.log('PASS',id,f.name);}
 }
 const reset=await run(p.solution);assert.equal(reset.ok,true);assert.deepEqual(reset.rows,p.fixtures[0].expected);
 console.log('PASS quoted semicolon and fresh database');
})().catch(e=>{console.error(e);process.exitCode=1;});
