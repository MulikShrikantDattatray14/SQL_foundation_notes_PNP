(() => {
'use strict';
const el=id=>document.getElementById(id);
const node=(tag,text)=>{const e=document.createElement(tag);if(text!==undefined)e.textContent=text;return e;};
const params=new URLSearchParams(location.search);
const repo='https://github.com/MulikShrikantDattatray14/SQL-Problem-Solving/blob/main/';
const label=s=>s.replaceAll('-',' ');
const url=id=>'practice.html?id='+encodeURIComponent(id);
const safeLink=(href,text)=>{const u=new URL(href);if(u.protocol!=='https:'||u.hostname!=='github.com')throw Error('Invalid source link');const a=node('a',text);a.href=u.href;return a;};
function options(select,values,all){select.replaceChildren();const o=node('option',all);o.value='';select.append(o);for(const v of values){const opt=node('option',label(v));opt.value=v;select.append(opt);}}
async function init(){
 const response=await fetch('portal/data/sql-question-catalog.json');if(!response.ok)throw Error('Catalog request failed');
 const data=await response.json();if(data.schemaVersion!==1||!Array.isArray(data.records))throw Error('Unsupported catalog');
 const map=new Map(data.records.map(r=>[r.id,r]));const canonical=data.records.filter(r=>r.id===r.canonicalId);
 if(map.size!==data.records.length||canonical.length!==data.counts.canonical||data.records.some(r=>map.get(r.canonicalId)?.canonicalId!==r.canonicalId))throw Error('Invalid catalog IDs');
 const groups=new Map(canonical.map(r=>[r.id,[]]));for(const r of data.records)groups.get(r.canonicalId).push(r);
 el('catalog-total').textContent=canonical.length+' canonical candidates · '+data.records.length+' source exercises';
 const difficulties=['Easy','Medium','Hard','Expert'];for(const d of difficulties)el('difficulty-summary').append(node('p',d+': '+canonical.filter(r=>r.difficulty===d).length));
 const topics=[...new Set(canonical.map(r=>r.topic))].sort();const providers=[...new Set(data.records.map(r=>r.provider))].sort();
 const id=params.get('id');
 if(id!==null){const requested=map.get(id);if(!requested){el('practice-status').textContent='Question ID not found. Return to the catalog.';el('practice-status').append(node('br'),safeReturn());return;}
 const r=map.get(requested.canonicalId);if(id!==r.id){history.replaceState(null,'',url(r.id));}
 el('practice-title').textContent=r.title;el('practice-status').textContent=id===r.id?'Question '+r.id:'Source alias '+id+' resolves to '+r.id;
 el('detail-meta').textContent=r.id+' · '+label(r.topic)+' · '+r.difficulty+' · '+r.provider;
 for(const s of groups.get(r.id)){const a=node('article');a.append(node('strong',s.id+' · '+s.provider),safeLink(s.sourceUrl,'Open original source'),node('p','Archived status (not personal progress): '+s.historicalStatus));el('source-links').append(a);}
 el('source-links').append(safeLink(repo+r.folderPath,'Open arranged question folder'));el('detail-view').hidden=false;window.openPracticeWorkspace(r.id);
 }else{
 const search=el('question-search'),topic=el('topic-filter'),difficulty=el('difficulty-filter'),provider=el('provider-filter');
 options(topic,topics,'All topics');options(difficulty,difficulties,'All difficulties');options(provider,providers,'All sources');
 for(const [control,key] of [[topic,'topic'],[difficulty,'difficulty'],[provider,'provider']]){const value=params.get(key);if([...control.options].some(o=>o.value===value))control.value=value;}
 search.value=params.get('q')||'';
 function render(){const q=search.value.trim().toLowerCase();const matches=canonical.filter(r=>(!topic.value||r.topic===topic.value)&&(!difficulty.value||r.difficulty===difficulty.value)&&(!provider.value||groups.get(r.id).some(s=>s.provider===provider.value))&&(!q||groups.get(r.id).some(s=>(s.id+' '+s.title).toLowerCase().includes(q))));
 el('match-count').textContent=matches.length+' of '+canonical.length+' questions'+(matches.length?'':' — no matches.');el('question-list').replaceChildren();
 for(const r of matches){const a=node('a');a.className='chapter-card practice-question';a.href=url(r.id);a.append(node('small',r.id+' · '+r.difficulty),node('strong',r.title),node('small',label(r.topic)+' · '+groups.get(r.id).map(s=>s.provider).filter((v,i,a)=>a.indexOf(v)===i).join(' / ')));el('question-list').append(a);}
 const p=new URLSearchParams();for(const [k,v] of [['q',search.value],['topic',topic.value],['difficulty',difficulty.value],['provider',provider.value]])if(v)p.set(k,v);history.replaceState(null,'','practice.html'+(p.size?'?'+p:''));
 }
 search.addEventListener('input',render);for(const c of [topic,difficulty,provider])c.addEventListener('change',render);el('clear-filters').addEventListener('click',()=>{search.value=topic.value=difficulty.value=provider.value='';render();});el('practice-status').textContent='Browse the canonical practice catalog. Practice packages available for PNP-P001 and BC-01-011; other fixtures are pending.';el('catalog-view').hidden=false;render();
 }
 for(const t of topics){const a=node('a',label(t)+' ('+canonical.filter(r=>r.topic===t).length+')');a.href='practice.html?topic='+encodeURIComponent(t);el('practice-topics').append(a);}
}
function safeReturn(){const a=node('a','Return to catalog');a.href='practice.html';return a;}
init().catch(e=>{el('practice-status').textContent='Unable to load the question catalog. Refresh to retry.';console.error(e);});
})();
