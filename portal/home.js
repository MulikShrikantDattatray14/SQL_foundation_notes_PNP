(() => {
  'use strict';
  const sidebar=document.querySelector('#chapters'), list=document.querySelector('#chapter-list'), search=document.querySelector('#search'), status=document.querySelector('#search-status');
  // Stable chapter reader route.
  const chapterUrl=c=>'chapter.html?id='+c.id;
  for (const c of CHAPTERS) { const a=document.createElement('a'); a.href=chapterUrl(c); a.textContent=c.id+' · '+c.title; sidebar.append(a); }
  function render() {
    list.replaceChildren();
    const q=search.value.trim().toLowerCase();
    const matches=CHAPTERS.filter(c=>(c.id+' '+c.title).toLowerCase().includes(q));
    status.textContent=matches.length+' of '+CHAPTERS.length+' chapters'+(matches.length ? '' : ' — try another search.');
    for(const c of matches) { const a=document.createElement('a'); a.className='chapter-card'; a.href=chapterUrl(c); const s=document.createElement('small'); s.textContent='CHAPTER '+c.id; const b=document.createElement('strong'); b.textContent=c.title; const hint=document.createElement('small'); hint.textContent='Notes · practice · flashcards · mastery checklist'; a.append(s,b,hint); list.append(a); }
  }
  search.addEventListener('input',render); render();
})();