(() => {
'use strict';
const el=id=>document.getElementById(id);
const create=(tag,text)=>{const e=document.createElement(tag);if(text!==undefined)e.textContent=text;return e;};
const same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const rowsMatch=(a,b,ordered)=>ordered?same(a,b):same(a.map(r=>JSON.stringify(r)).sort(),b.map(r=>JSON.stringify(r)).sort());
function runFixture(sql,fixture,inspect=false){
 return new Promise(resolve=>{
  let worker;try{worker=new Worker('portal/sql-worker.js');}catch(e){resolve({ok:false,error:String(e)});return;}
  let timer;const finish=result=>{clearTimeout(timer);worker.terminate();resolve(result);};
  timer=setTimeout(()=>finish({ok:false,error:'Execution timed out (15 seconds, including engine startup).'}),15000);
  worker.onmessage=e=>finish(e.data);worker.onerror=e=>finish({ok:false,error:e.message||'Worker failed to load.'});
  worker.postMessage({sql,setup:fixture.setup,inspect});
 });
}
function renderTable(target,columns,rows){
 const wrap=create('div');wrap.className='sql-table-wrap';const table=create('table'),head=create('thead'),hr=create('tr');
 for(const c of columns){const th=create('th',c);th.scope='col';hr.append(th);}head.append(hr);table.append(head);
 const body=create('tbody');for(const row of rows){const tr=create('tr');for(const v of row)tr.append(create('td',v===null?'NULL':typeof v==='string'?JSON.stringify(v):String(v)));body.append(tr);}table.append(body);wrap.append(table);target.append(wrap);if(!rows.length)target.append(create('p','0 rows'));
}
const tones=['blue','teal','purple','amber','rose','slate'];
function panel(target,name,cols,rows,tone){const section=create('section');section.className='academy-fixture '+tone;section.append(create('h4',name));renderTable(section,cols,rows);target.append(section);return section;}
async function fixtureTables(target,p){
 const box=create('div');box.className='fixture-data';target.append(box);
 const select=create('select');select.setAttribute('aria-label','Input test case');p.fixtures.forEach((f,i)=>{const o=create('option',f.name);o.value=i;select.append(o)});const label=create('label','Explore sample data ');label.append(select);box.append(label);const view=create('div');box.append(view);
 let generation=0;
 async function paint(){const token=++generation,f=p.fixtures[Number(select.value)];view.replaceChildren(create('p','Loading SQLite tables…'));const result=await runFixture(null,f,true);if(token!==generation)return;view.replaceChildren();
 if(result.ok){view.append(create('h3','Database schema'));result.tables.forEach((t,i)=>panel(view,t.name,['Column','Declared type','Key / rule'],t.fields,tones[i%tones.length]));view.append(create('h3','Input tables'));result.tables.forEach((t,i)=>{panel(view,t.name+' · '+t.rows.length+' rows'+(t.truncated?'+':''),t.columns,t.rows,tones[i%tones.length]);});}
 else view.append(create('p','Table preview unavailable: '+result.error));
 const original=create('details');original.append(create('summary','Raw schema and setup SQL'),create('pre',p.schema),create('pre',f.setup));view.append(original,create('h3','Expected output'));panel(view,'Expected result',p.columns,f.expected,'green');
 }
 select.onchange=paint;await paint();
}
window.openPracticeWorkspace=async id=>{
 const target=el('practice-workspace');if(!/^(?:PNP-[AP]\d{3}|BC-[0-9A-F]{2}-\d{3})$/.test(id))return;
 try{
  const res=await fetch('portal/data/practice/'+encodeURIComponent(id)+'.json');if(res.status===404)return;if(!res.ok)throw Error('Fixture unavailable');
  const p=await res.json();const {readSubmissions,saveSubmission}=await import('./submission-store.js');if(p.id!==id||p.version!==1||!p.fixtures.length)throw Error('Invalid fixture');
  target.replaceChildren(create('p',p.task));const provenance=create('details');provenance.append(create('summary','Dataset notes'),create('p',p.provenance));target.append(provenance);
  const dataPanel=create('div');dataPanel.className='practice-data-panel';const editorPanel=create('div');editorPanel.className='practice-editor-panel';const layout=create('div');layout.className='practice-split';layout.append(dataPanel,editorPanel);target.append(layout);const tablesReady=fixtureTables(dataPanel,p);
  const label=create('label','Your SQL query');const editor=create('textarea');editor.rows=8;editor.spellcheck=false;editor.value=p.starter;editor.setAttribute('aria-label','Your SQL query');editor.setAttribute('autocapitalize','off');label.append(editor);editorPanel.append(label);
  const controls=create('div');controls.className='sql-controls';const submit=create('button','Submit for review');submit.type='button';
  const run=create('button','Run selected case'),check=create('button','Check all public fixtures'),reset=create('button','Reset editor');for(const b of [run,check,reset])b.type='button';const copy=create('button','Copy SQL');copy.type='button';copy.onclick=async()=>{try{await navigator.clipboard.writeText(editor.value);status.textContent='Query copied.';}catch{status.textContent='Clipboard unavailable; select the query to copy manually.';}};controls.append(run,check,submit,reset,copy);editorPanel.append(controls);
  const status=create('p');status.setAttribute('role','status');editorPanel.append(status);const historyPanel=create('details');historyPanel.className='submission-history';editorPanel.append(historyPanel);function paintHistory(){historyPanel.replaceChildren(create('summary','My saved submissions (this browser)'));const history=readSubmissions(id);if(!history.length)historyPanel.append(create('p','No local submissions saved.'));for(const entry of history.slice().reverse()){const item=create('details');item.append(create('summary','Version '+entry.version+' · Public fixtures passed · Review pending'),create('p',entry.savedAt),create('pre',entry.sql));const restore=create('button','Load this SQL into editor');restore.type='button';restore.onclick=()=>{editor.value=entry.sql;status.textContent='Saved version loaded; recheck before submitting changes.';};item.append(restore);historyPanel.append(item)}}paintHistory();const output=create('div');editorPanel.append(output);
  const hint=create('details');hint.append(create('summary','Hint'),create('p',p.hint));const solution=create('details');solution.append(create('summary','Show adapted solution'),create('p',p.solutionProvenance),create('pre',p.solution));editorPanel.append(hint,solution);
  reset.onclick=()=>{editor.value=p.starter;output.replaceChildren();status.textContent='Editor reset.';};
  async function execute(all,submission=false){
   const sql=editor.value;for(const b of [run,check,submit,reset,copy])b.disabled=true;editor.disabled=true;output.replaceChildren();status.textContent='Executing in isolated SQLite worker…';
   let passed=0;const evidence=[];const selected=Number(dataPanel.querySelector('select')?.value||0);const fixtures=all?p.fixtures:p.fixtures.slice(selected,selected+1);
   try{for(const f of fixtures){const result=await runFixture(sql,f);const section=create('section');section.append(create('h3',f.name));output.append(section);
    if(!result.ok){section.append(create('p','Execution error: '+result.error));continue;}
    const match=same(result.columns,p.columns)&&rowsMatch(result.rows,f.expected,p.ordered);if(match)passed++;evidence.push({name:f.name,match});
    section.append(create('p',match?'Output matches expected rows.':'Output differs from expected rows.'));panel(section,'Your result',result.columns,result.rows,match?'green':'amber');
    if(!match){section.append(create('h4','Expected'));panel(section,'Expected result',p.columns,f.expected,'green');}
   }status.textContent=passed+' / '+fixtures.length+' public fixtures matched. No personal solve credit saved.';if(submission){if(passed===p.fixtures.length&&evidence.length===p.fixtures.length){try{const saved=saveSubmission(id,sql,evidence);paintHistory();status.textContent='Version '+saved.version+' saved in this browser. All public fixtures passed; correctness review and explanation generation pending.';target.dispatchEvent(new CustomEvent('academy-submission-saved',{detail:saved}));}catch(e){status.textContent='Public fixtures passed, but submission storage failed: '+e.message;}}else status.textContent+=' Submission not accepted; fix the mismatches and retry.';}
   }finally{for(const b of [run,check,submit,reset,copy])b.disabled=false;editor.disabled=false;}
  }
  run.onclick=()=>execute(false);check.onclick=()=>execute(true);submit.onclick=()=>execute(true,true);const {mountSolutionTabs}=await import('./solution-tabs.js');await mountSolutionTabs(target,id,runFixture,panel);await tablesReady;
 }catch(e){target.textContent='Practice fixture could not be loaded: '+e.message;}
};
})();
