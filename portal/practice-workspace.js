(() => {
'use strict';
const el=id=>document.getElementById(id);
const create=(tag,text)=>{const e=document.createElement(tag);if(text!==undefined)e.textContent=text;return e;};
const same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const rowsMatch=(a,b,ordered)=>ordered?same(a,b):same(a.map(r=>JSON.stringify(r)).sort(),b.map(r=>JSON.stringify(r)).sort());
function runFixture(sql,fixture){
 return new Promise(resolve=>{
  let worker;try{worker=new Worker('portal/sql-worker.js');}catch(e){resolve({ok:false,error:String(e)});return;}
  let timer;const finish=result=>{clearTimeout(timer);worker.terminate();resolve(result);};
  timer=setTimeout(()=>finish({ok:false,error:'Execution timed out (15 seconds, including engine startup).'}),15000);
  worker.onmessage=e=>finish(e.data);worker.onerror=e=>finish({ok:false,error:e.message||'Worker failed to load.'});
  worker.postMessage({sql,setup:fixture.setup});
 });
}
function renderTable(target,columns,rows){
 const wrap=create('div');wrap.className='sql-table-wrap';const table=create('table'),head=create('thead'),hr=create('tr');
 for(const c of columns){const th=create('th',c);th.scope='col';hr.append(th);}head.append(hr);table.append(head);
 const body=create('tbody');for(const row of rows){const tr=create('tr');for(const v of row)tr.append(create('td',v===null?'NULL':typeof v==='string'?JSON.stringify(v):String(v)));body.append(tr);}table.append(body);wrap.append(table);target.append(wrap);if(!rows.length)target.append(create('p','0 rows'));
}
function pilotTables(target,p){
 const data={
 'PNP-P001':{name:'Products',fields:[['ProductID','INTEGER','PRIMARY KEY'],['Brand','TEXT','Nullable']],rows:[[1,' Lotus '],[2,'Lotus'],[3,null],[4,''],[5,'   '],[6,'Amber'],[7,'Zephyr'],[8,'Amber']]},
 'BC-01-011':{name:'Views',fields:[['article_id','INTEGER','—'],['author_id','INTEGER','—'],['viewer_id','INTEGER','—'],['view_date','TEXT','—']],rows:[[12,9,9,'2026-02-01'],[13,2,2,'2026-02-02'],[13,2,2,'2026-02-02'],[14,5,9,'2026-02-03'],[15,9,9,'2026-02-04']]}
 }[p.id];if(!data)return false;
 const panel=(name,cols,rows,tone)=>{const section=create('section');section.className='academy-fixture '+tone;section.append(create('h4',name));renderTable(section,cols,rows);target.append(section)};
 target.append(create('h3','Database schema'));panel(data.name,['Column','Type','Constraint'],data.fields,'blue');target.append(create('h3','Sample input'));panel(data.name,data.fields.map(r=>r[0]),data.rows,'blue');const original=create('details');original.append(create('summary','Original schema and fixture SQL'),create('pre',p.schema),create('pre',p.fixtures[0].setup));target.append(original,create('h3','Predict the expected output'));const expected=create('details');expected.append(create('summary','Reveal expected sample output'));panelExpected(expected,p);target.append(expected);return true;
}
function panelExpected(target,p){const section=create('section');section.className='academy-fixture green';section.append(create('h4','Expected result'));renderTable(section,p.columns,p.fixtures[0].expected);target.append(section)}

window.openPracticeWorkspace=async id=>{
 const target=el('practice-workspace');if(!["PNP-P001","BC-01-011","BC-01-001","BC-01-002","BC-01-005","BC-01-006","BC-01-007","BC-01-008","BC-01-010","BC-0A-004","BC-0A-006","BC-0A-007","BC-0A-008","BC-0A-009","BC-0A-013","PNP-P002","PNP-P008","BC-01-013","BC-02-001","BC-02-002","BC-02-003","BC-02-006","BC-02-007","BC-02-008","BC-02-011","BC-02-012","BC-0A-010","BC-0A-011","BC-0A-015","BC-0A-016","BC-0A-021","PNP-A001","PNP-A004","PNP-A005","PNP-A010","PNP-A012","PNP-A014","PNP-P015","PNP-P016","PNP-P017","PNP-P018","PNP-P019","BC-02-004","BC-02-009","BC-07-005","PNP-A006","PNP-A008","PNP-A009","PNP-A011","PNP-A013","PNP-P026","PNP-P027","PNP-P029","PNP-P038","PNP-P039","PNP-P046","PNP-P053","PNP-P070","PNP-P077","BC-05-008","BC-07-003","BC-07-004","BC-07-006","BC-03-001","BC-03-002","BC-03-003","BC-03-006","BC-03-007","BC-03-008","BC-03-009","BC-03-011","BC-04-001","BC-04-002","BC-04-003","BC-04-007","BC-04-008","BC-04-009","BC-04-010","BC-0A-001","BC-0A-002","BC-0A-003","BC-0A-005","BC-0A-012","BC-0A-014","BC-0A-022","BC-0A-023","BC-0A-024","BC-0A-025","PNP-A016","PNP-A020","PNP-P009","PNP-P010","PNP-P011","PNP-P012","PNP-P013","PNP-P014","PNP-P021","PNP-P022","PNP-P025","BC-03-004","BC-03-005","BC-03-010","BC-04-004","BC-04-005","BC-04-006","PNP-A017","PNP-A018","PNP-A019","PNP-A021","PNP-A022","PNP-A023","PNP-A024","PNP-A025","PNP-A027","PNP-A039","PNP-P035","PNP-P036","PNP-P047","PNP-P048","PNP-P050","PNP-P051","PNP-P052","PNP-P054","PNP-P055","PNP-P059","PNP-P084","BC-08-003","BC-08-004","BC-08-006","BC-08-007","BC-05-001","BC-05-002","BC-05-003","BC-05-006","BC-05-009","BC-05-010","BC-07-001","BC-01-012","BC-08-001","BC-08-002","BC-08-005"].includes(id))return;
 try{
  const res=await fetch('portal/data/practice/'+encodeURIComponent(id)+'.json');if(!res.ok)throw Error('Fixture unavailable');
  const p=await res.json();if(p.id!==id||p.version!==1||!p.fixtures.length)throw Error('Invalid fixture');
  target.replaceChildren(create('p',p.task),create('p',p.provenance));
  if(!pilotTables(target,p)){target.append(create('h3','Schema'),create('pre',p.schema),create('h3','Sample setup'),create('pre',p.fixtures[0].setup),create('h3','Expected sample output'));renderTable(target,p.columns,p.fixtures[0].expected);}
  const label=create('label','Your SQL query');const editor=create('textarea');editor.rows=8;editor.spellcheck=false;editor.value=p.starter;label.append(editor);target.append(label);
  const controls=create('div');controls.className='sql-controls';
  const run=create('button','Run sample'),check=create('button','Check all public fixtures'),reset=create('button','Reset editor');for(const b of [run,check,reset])b.type='button';controls.append(run,check,reset);target.append(controls);
  const status=create('p');status.setAttribute('role','status');target.append(status);const output=create('div');target.append(output);
  const hint=create('details');hint.append(create('summary','Hint'),create('p',p.hint));const solution=create('details');solution.append(create('summary','Show adapted solution'),create('p',p.solutionProvenance),create('pre',p.solution));target.append(hint,solution);
  reset.onclick=()=>{editor.value=p.starter;output.replaceChildren();status.textContent='Editor reset.';};
  async function execute(all){
   const sql=editor.value;for(const b of [run,check,reset])b.disabled=true;editor.disabled=true;output.replaceChildren();status.textContent='Executing in isolated SQLite worker…';
   let passed=0;const fixtures=all?p.fixtures:p.fixtures.slice(0,1);
   try{for(const f of fixtures){const result=await runFixture(sql,f);const section=create('section');section.append(create('h3',f.name));output.append(section);
    if(!result.ok){section.append(create('p','Execution error: '+result.error));continue;}
    const match=same(result.columns,p.columns)&&rowsMatch(result.rows,f.expected,p.ordered);if(match)passed++;
    section.append(create('p',match?'Output matches expected rows.':'Output differs from expected rows.'));renderTable(section,result.columns,result.rows);
    if(!match){section.append(create('h4','Expected'));renderTable(section,p.columns,f.expected);}
   }status.textContent=passed+' / '+fixtures.length+' public fixtures matched. No personal solve credit saved.';
   }finally{for(const b of [run,check,reset])b.disabled=false;editor.disabled=false;}
  }
  run.onclick=()=>execute(false);check.onclick=()=>execute(true);
 }catch(e){target.textContent='Practice fixture could not be loaded: '+e.message;}
};
})();
