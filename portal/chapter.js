// Source files remain authoritative. No copying, rewriting or learner credit.
const byId=id=>document.getElementById(id);
const chapter=CHAPTERS.find(c=>c.id===new URLSearchParams(location.search).get('id'));
const resources=[['notes','Notes','Notes.md'],['practice','SQL practice','Practice.sql'],['recall','Flashcards','Flashcards.md'],['mastery','Mastery checklist','Mastery-Checklist.md']];
const content=byId('reader-content'),status=byId('reader-status'),tabs=byId('resource-tabs'),toc=byId('heading-links');
let request=0;
let stopContents=()=>{};
function enhanceCode(){
 for(const block of content.querySelectorAll('pre')){
  const code=block.querySelector('code');
  if(code?.classList.contains('language-mermaid'))continue;
  const raw=code?.textContent??block.textContent;
  const lang=code?.className.match(/language-([\w+-]+)/)?.[1]||'text';
  const wrap=document.createElement('div');wrap.className='reader-code';
  const bar=document.createElement('div');bar.className='code-toolbar';
  const label=document.createElement('span');label.textContent=lang==='sql'?'SQL':lang.toUpperCase();
  const copy=document.createElement('button');copy.type='button';copy.textContent='Copy';
  copy.addEventListener('click',async()=>{try{await navigator.clipboard.writeText(raw);copy.textContent='Copied';}catch{copy.textContent='Copy unavailable';}setTimeout(()=>{copy.textContent='Copy';},1800);});
  bar.append(label,copy);block.before(wrap);wrap.append(bar,block);
  if(lang==='sql'){
   const target=code||block;
   const pattern=/(--[^\n]*|\/\*[\s\S]*?\*\/|'(?:''|[^'])*'|"(?:""|[^"])*"|\b(?:SELECT|FROM|WHERE|GROUP|BY|HAVING|ORDER|LIMIT|OFFSET|JOIN|INNER|LEFT|RIGHT|FULL|OUTER|CROSS|ON|AS|CASE|WHEN|THEN|ELSE|END|WITH|RECURSIVE|UNION|ALL|DISTINCT|INSERT|INTO|VALUES|UPDATE|SET|DELETE|CREATE|TABLE|DROP|ALTER|AND|OR|NOT|NULL|IS|IN|EXISTS|BETWEEN|LIKE|OVER|PARTITION|ROWS|RANGE|ASC|DESC|COUNT|SUM|AVG|MIN|MAX)\b|\b\d+(?:\.\d+)?\b)/gi;
   const frag=document.createDocumentFragment();let pos=0;
   for(const match of raw.matchAll(pattern)){frag.append(document.createTextNode(raw.slice(pos,match.index)));const span=document.createElement('span');span.className=match[0].startsWith('--')||match[0].startsWith('/*')?'sql-comment':/^['"]/.test(match[0])?'sql-string':/^\d/.test(match[0])?'sql-number':'sql-keyword';span.textContent=match[0];frag.append(span);pos=match.index+match[0].length;}
   frag.append(document.createTextNode(raw.slice(pos)));target.replaceChildren(frag);
  }
 }
}
function trackContents(){
 const headings=[...content.querySelectorAll('h1,h2,h3,h4')],links=[...toc.children];
 if(!headings.length)return;
 let queued=false;
 const update=()=>{queued=false;let active=0;for(let i=0;i<headings.length;i++){if(headings[i].getBoundingClientRect().top<=110)active=i;else break;}links.forEach((a,i)=>{if(i===active)a.setAttribute('aria-current','location');else a.removeAttribute('aria-current');});};
 const onScroll=()=>{if(!queued){queued=true;requestAnimationFrame(update);}};
 window.addEventListener('scroll',onScroll,{passive:true});window.addEventListener('resize',onScroll);update();
 stopContents=()=>{window.removeEventListener('scroll',onScroll);window.removeEventListener('resize',onScroll);};
}
function styleLearningContent(id){
 content.dataset.resource=id;
 for(const quote of content.querySelectorAll('blockquote')){if(/^quick revision/i.test(quote.textContent.trim()))quote.classList.add('revision-note');}
 for(const item of content.querySelectorAll('li')){const check=item.querySelector('input[type=checkbox]');if(check)item.classList.add('mastery-item');}
 if(id==='mastery'){
  for(const item of content.querySelectorAll('li')){if(/^\s*\[ \]/.test(item.textContent))item.classList.add('mastery-item');}
 }
 enhanceCode();trackContents();
}

function link(label,href){const a=document.createElement('a');a.textContent=label;a.href=href;return a;}
function pre(text){const p=document.createElement('pre');p.textContent=text;return p;}
function resourcePath(file){return chapter.path+'/'+file;}
function safeUrl(value){try{const url=new URL(value,new URL(chapter.path+'/',location.href));return ['http:','https:'].includes(url.protocol)?url.href:null;}catch{return null;}}
async function load(key){
 const resource=resources.find(r=>r[0]===key)||resources[0],run=++request;
 const [id,label,file]=resource;
 for(const a of tabs.children)a.setAttribute('aria-current',a.dataset.resource===id?'page':'false');
 stopContents();status.textContent='Loading '+label+'…';content.replaceChildren();toc.replaceChildren();content.dataset.resource=id;content.classList.remove('academy-pilot');delete content.dataset.diagramsReady;
 const source=byId('source-links');source.replaceChildren(link('Open original '+label,resourcePath(file)));
 try{
  const response=await fetch(resourcePath(file));if(!response.ok)throw Error('Resource unavailable');
  const raw=await response.text();if(run!==request)return;
  if(file.endsWith('.sql')){const script=pre(raw);const code=document.createElement('code');code.className='language-sql';code.textContent=raw;script.replaceChildren(code);content.append(script);enhanceCode();status.textContent='Original practice script — displayed, not executed.';return;}
  try{
   const [{marked},{default:DOMPurify}]=await Promise.all([import('https://cdn.jsdelivr.net/npm/marked@15.0.12/lib/marked.esm.js'),import('https://cdn.jsdelivr.net/npm/dompurify@3.2.6/dist/purify.es.mjs')]);
   if(run!==request)return;
   const fragment=DOMPurify.sanitize(marked.parse(raw),{RETURN_DOM_FRAGMENT:true,FORBID_TAGS:['style','iframe','form','input','button','object','embed','svg','math'],FORBID_ATTR:['style']});
   for(const el of fragment.querySelectorAll('a[href],img[src]')){const attr=el.tagName==='A'?'href':'src',value=el.getAttribute(attr);if(attr==='href'&&value.startsWith('#'))continue;const url=safeUrl(value);if(url&&new URL(url).origin===location.origin&&new URL(url).pathname.startsWith(new URL('./',location.href).pathname)){if(attr==='href'&&new URL(url).pathname.endsWith('/README.md'))el.setAttribute(attr,new URL('index.html',location.href).href);else el.setAttribute(attr,url);}else {el.removeAttribute(attr);if(attr==='href'){const span=document.createElement('span');span.textContent=el.textContent;span.className='reference-label';el.replaceWith(span);}}}
   content.append(fragment);
   if(chapter.id!=='01'&&id==='notes'&&!new URLSearchParams(location.search).has('reference')){
    try{const {mountChapter}=await import('./academy-chapters.js');if(run!==request)return;mountChapter(content,chapter.id);}catch(e){console.warn('Academy layout unavailable',e);}
   }
   if(chapter.id==='01'&&id==='notes'&&!new URLSearchParams(location.search).has('reference')){
    try{const [{mountAcademy},res]=await Promise.all([import('./academy-ch01.js'),fetch('Chapter-01/Academy.json')]);if(!res.ok)throw Error('Pilot data unavailable');const lessons=await res.json();if(run!==request)return;mountAcademy(content,lessons);}catch(e){console.warn('Chapter 1 pilot unavailable; original notes retained.',e);}
   }
   let n=0;for(const heading of content.querySelectorAll('h1,h2,h3,h4')){heading.id='section-'+(++n);const entry=link(heading.textContent,'#'+heading.id);entry.dataset.level=heading.tagName.slice(1);entry.addEventListener('click',()=>{for(let p=heading.parentElement;p&&p!==content;p=p.parentElement)if(p.tagName==='DETAILS')p.open=true;});toc.append(entry);}
   for(const table of content.querySelectorAll('table')){const wrap=document.createElement('div');wrap.className='table-wrap';table.before(wrap);wrap.append(table);}
   styleLearningContent(id);
   status.textContent=content.classList.contains('academy-pilot')?'Mastery edition · original references preserved.':'Original '+label+' · content audit pending.';
   // Use native SVG labels so the strict SVG sanitizer can retain text without foreignObject.
   const diagrams=[...content.querySelectorAll('pre code.language-mermaid')];
   const closedReferences=[...content.querySelectorAll('.academy-reference:not([open])')];
   content.dataset.diagramsReady='false';
   closedReferences.forEach(d=>{d.classList.add('academy-rendering');d.open=true;});
   if(diagrams.length){
    try{
     const {default:mermaid}=await import('https://cdn.jsdelivr.net/npm/mermaid@11.4.1/dist/mermaid.esm.min.mjs');
     if(run!==request)return;
     mermaid.initialize({startOnLoad:false,securityLevel:'strict',theme:'base',htmlLabels:false,flowchart:{htmlLabels:false},themeVariables:{
      fontFamily:'system-ui, sans-serif',fontSize:'15px',primaryColor:'#e8f0fe',primaryTextColor:'#172b4d',primaryBorderColor:'#7096cf',lineColor:'#64748b',secondaryColor:'#e0f2fe',tertiaryColor:'#fef3c7',background:'#ffffff',textColor:'#172b4d',mainBkg:'#e8f0fe',edgeLabelBackground:'#ffffff'
     }});
     for(let i=0;i<diagrams.length;i++){
      if(run!==request)return;
      const block=diagrams[i].parentElement;
      try{
       const {svg}=await mermaid.render('diagram-'+run+'-'+i,diagrams[i].textContent);
       if(run!==request)return;
       const safe=DOMPurify.sanitize(svg,{RETURN_DOM_FRAGMENT:true,USE_PROFILES:{svg:true,svgFilters:true},FORBID_TAGS:['foreignObject']});
       const graphic=safe.querySelector('svg');
       if(!graphic||![...graphic.querySelectorAll('text')].some(node=>node.textContent.trim()))throw Error('Diagram has no native text labels');
       const figure=document.createElement('figure');figure.className='mermaid';
       graphic.setAttribute('role','img');graphic.setAttribute('aria-label','Learning diagram '+(i+1)+'; source available below');
       figure.append(safe);
       const caption=document.createElement('figcaption');caption.textContent='Diagram '+(i+1);figure.append(caption);
       const details=document.createElement('details');details.className='diagram-source';
       const summary=document.createElement('summary');summary.textContent='Diagram source';details.append(summary);
       block.before(figure,details);details.append(block);
      }catch{
       const note=document.createElement('p');note.className='diagram-fallback';note.textContent='Diagram preview unavailable. The original diagram source is shown below.';block.before(note);
      }
     }
    }catch{/* Keep the exact source visible if the renderer is unavailable. */}
   }
   closedReferences.forEach(d=>{d.open=false;d.classList.remove('academy-rendering');});
   content.dataset.diagramsReady='true';
  }catch{if(run!==request)return;content.replaceChildren(pre(raw));status.textContent='Formatted view unavailable. Full original text shown instead.';}
 }catch{if(run===request)status.textContent='Unable to load this resource. Use the original source link or retry.';}
}
for(const c of CHAPTERS){const a=link(c.id+' · '+c.title,'chapter.html?id='+c.id);if(c===chapter)a.setAttribute('aria-current','page');byId('chapters').append(a);}
if(!chapter){status.textContent='Unknown chapter. Select a chapter from the navigation.';content.append(link('Browse all chapters','index.html#foundation-title'));}
else{
 byId('chapter-title').textContent='Chapter '+chapter.id+' — '+chapter.title;
 for(const [id,label] of resources){const a=link(label,'#'+id);a.dataset.resource=id;a.addEventListener('click',e=>{e.preventDefault();history.replaceState(null,'','#'+id);load(id);});tabs.append(a);}
 const neighbors=byId('chapter-neighbors'),index=CHAPTERS.indexOf(chapter);
 if(index>0)neighbors.append(link('← Previous chapter','chapter.html?id='+CHAPTERS[index-1].id));
 if(index<CHAPTERS.length-1)neighbors.append(link('Next chapter →','chapter.html?id='+CHAPTERS[index+1].id));
 const extras=document.createElement('p');extras.append(link('Original interactive flashcards & checklist',resourcePath('Flashcards.html')));
 if(chapter.id==='04'||chapter.id==='05'){extras.append(' · ',link('Download practice dataset',resourcePath(chapter.id==='04'?'customers.csv':'hackers.csv')));}
 neighbors.before(extras);load(location.hash.slice(1));
}
