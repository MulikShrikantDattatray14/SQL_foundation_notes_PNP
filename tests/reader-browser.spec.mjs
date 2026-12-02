import { test, expect } from '@playwright/test';
import { readFileSync } from 'node:fs';
const base=process.env.PORTAL_URL||'http://127.0.0.1:8765/';
for(const id of Array.from({length:16},(_,i)=>String(i+1).padStart(2,'0'))){
 const source=readFileSync('Chapter-'+id+'/Notes.md','utf8');
 const count=[...source.matchAll(/\x60\x60\x60mermaid\s*\n[\s\S]*?\x60\x60\x60/g)].length;
 test('chapter '+id+' renders '+count+' diagrams',async({page})=>{
  await page.goto(base+'chapter.html?id='+id+(id==='01'?'&reference=1':''));
  await expect(page.locator('#reader-content h1').first()).toBeVisible({timeout:60000});
  await expect(page.locator('figure.mermaid')).toHaveCount(count,{timeout:60000});
  await expect(page.locator('.diagram-fallback')).toHaveCount(0);
  for(const figure of await page.locator('figure.mermaid').all()){
   const result=await figure.evaluate(el=>{const labels=[...el.querySelectorAll('svg text')].filter(t=>t.textContent.trim());return {labels:labels.length,visible:labels.every(t=>{const s=getComputedStyle(t),b=t.getBoundingClientRect();return s.display!=='none'&&s.visibility!=='hidden'&&s.opacity!=='0'&&b.width>0&&b.height>0;})}});
   expect(result.labels).toBeGreaterThan(0);expect(result.visible).toBe(true);
  }
  if(id==='10'){
   const expected=['Identify desired output grain','Identify categories and conditions','Choose CASE outputs','Choose COUNT or SUM or MAX','Choose NULL or zero semantics','GROUP BY required keys','Verify boundaries and duplicate grain'];
   const labels=await page.locator('figure.mermaid svg .node text').evaluateAll(nodes=>nodes.map(node=>{
    const walker=document.createTreeWalker(node,NodeFilter.SHOW_TEXT);const parts=[];while(walker.nextNode())parts.push(walker.currentNode.nodeValue);return parts.join(' ').replace(/\s+/g,' ').trim();
   }));
   expect(labels).toEqual(expected);
  }
  await expect(page.locator('.diagram-source[open]')).toHaveCount(0);
  await page.locator('#theme').click();
  await expect(page.locator('html')).toHaveAttribute('data-theme','dark');
  await expect(page.locator('figure.mermaid')).toHaveCount(count);
  for(const figure of await page.locator('figure.mermaid').all())expect(await figure.evaluate(el=>{const labels=[...el.querySelectorAll('svg text')].filter(t=>t.textContent.trim());return labels.length>0&&labels.every(t=>{const s=getComputedStyle(t),b=t.getBoundingClientRect();return s.display!=='none'&&s.visibility!=='hidden'&&s.opacity!=='0'&&b.width>0&&b.height>0;})})).toBe(true);
  await page.setViewportSize({width:390,height:844});
  expect(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1)).toBe(true);
 });
}
test('SQL highlighting preserves source and recall works',async({page})=>{
 await page.goto(base+'chapter.html?id=10');
 await expect(page.locator('.sql-keyword').first()).toBeVisible({timeout:60000});
 await expect(page.locator('.code-toolbar button').first()).toBeVisible();
 await page.locator('[data-resource=recall]').click();
 const card=page.locator('#reader-content details').first();
 await expect(card).toBeVisible();
 await card.locator('summary').click();
 await expect(card).toHaveAttribute('open','');
 await page.locator('[data-resource=mastery]').click();
 await expect(page.locator('#reader-content li').first()).toBeVisible();
});

test('Chapter 1 mastery pilot retains every section and executes SQL',async({page})=>{
 await page.goto(base+'chapter.html?id=01');
 await expect(page.locator('.academy-lesson')).toHaveCount(17,{timeout:60000});
 await expect(page.locator('.academy-reference')).toHaveCount(17);
 await expect(page.locator('#reader-content')).toHaveAttribute('data-diagrams-ready','true',{timeout:60000});
 await expect(page.locator('.academy-reference[open]')).toHaveCount(0);
 await expect(page.locator('.academy-recall')).toHaveCount(17);
 const lesson=page.locator('[data-lesson="7"]');await lesson.getByLabel('Department').selectOption('IT');await lesson.getByRole('button',{name:'Run SQL'}).click();await expect(lesson.getByRole('status')).toHaveText('Executed · 2 rows',{timeout:30000});
 await expect(lesson.locator('.academy-table.green tbody tr')).toHaveCount(2);
 await page.locator('[data-resource="recall"]').click();await expect(page.locator('#reader-content details')).toHaveCount(26);
 await page.locator('[data-resource="mastery"]').click();await expect(page.locator('#reader-content li')).toHaveCount(24);
});
test('Chapter 1 practice fixtures show structured schema and input',async({page})=>{
 await page.goto(base+'practice.html?id=PNP-P001');await expect(page.locator('.academy-fixture')).toHaveCount(3,{timeout:60000});
 await expect(page.locator('.academy-fixture.blue').nth(1).locator('tbody tr')).toHaveCount(8);
 await page.locator('#practice-workspace textarea').fill("SELECT DISTINCT TRIM(Brand) AS Brand FROM Products WHERE NULLIF(TRIM(Brand),'') IS NOT NULL ORDER BY Brand;");
 await page.getByRole('button',{name:'Check all public fixtures'}).click();await expect(page.locator('#practice-workspace [role=status]')).toContainText('3 / 3 public fixtures matched',{timeout:60000});
});

test('Chapter 1 source reference parity and learning controls',async({page})=>{
 test.setTimeout(180000);
 await page.goto(base+'chapter.html?id=01&reference=1');
 await expect(page.locator('#reader-content')).toHaveAttribute('data-diagrams-ready','true',{timeout:60000});
 const source=await page.locator('#reader-content').evaluate(el=>{const heads=[...el.children].filter(n=>n.tagName==='H2'&&/^\d+\./.test(n.textContent));return heads.map((h,i)=>{const nodes=[];for(let n=h.nextSibling;n&&n!==heads[i+1];n=n.nextSibling)nodes.push(n);return nodes.map(n=>{const c=n.cloneNode(true);c.querySelectorAll?.('figure.mermaid').forEach(x=>x.remove());return c.nodeName==='FIGURE'?'':c.textContent}).join('').replace(/\s+/g,' ').trim()})});
 await page.goto(base+'chapter.html?id=01');
 await expect(page.locator('#reader-content')).toHaveAttribute('data-diagrams-ready','true',{timeout:60000});
 const references=await page.locator('.academy-reference').evaluateAll(nodes=>nodes.map(d=>[...d.childNodes].filter(n=>n.nodeName!=='SUMMARY').map(n=>{const c=n.cloneNode(true);c.querySelectorAll?.('figure.mermaid').forEach(x=>x.remove());return c.nodeName==='FIGURE'?'':c.textContent}).join('').replace(/\s+/g,' ').trim()));
 // Mermaid CSS is generated per render; IDs are stable on each fresh page. Compare source text including all code and table content.
 expect(references).toEqual(source);
 await expect(page.locator('.academy-demo')).toHaveCount(17);
 const sales=page.locator('[data-lesson="2"]');await sales.getByLabel('Investigate').selectOption('Mumbai');await expect(sales.locator('.academy-feedback')).toContainText('80% decline');
 const anatomy=page.locator('[data-lesson="5"]');await anatomy.getByLabel('Highlight').selectOption('Column');await expect(anatomy.locator('.academy-highlight')).toHaveCount(5);await anatomy.getByLabel('Highlight').selectOption('Cell');await expect(anatomy.locator('.academy-highlight')).toHaveCount(1);
 const norm=page.locator('[data-lesson="6"]');await norm.getByLabel('Rahul’s phone').fill('123456');await expect(norm.locator('.academy-table.blue')).toContainText('123456');await expect(norm.locator('.academy-table.teal tbody tr')).toHaveCount(4);
 const naming=page.locator('[data-lesson="12"]');await naming.getByLabel('Name').selectOption('employee_details');await expect(naming).toContainText('Correct: readable snake_case');
 const sql=page.locator('[data-lesson="8"]');await sql.getByLabel('Aggregation').selectOption('SUM');await sql.getByRole('button',{name:'Run SQL'}).click();await expect(sql.locator('.academy-table.green')).toContainText('30000',{timeout:30000});
 const lab=page.locator('[data-lesson="14"]');await lab.getByLabel('SQL query').fill('SELECT COUNT(*) AS total FROM employees;');await lab.getByRole('button',{name:'Run SQL'}).click();await expect(lab.locator('.academy-table.green tbody')).toHaveText('5',{timeout:30000});
 for(const d of await page.locator('.academy-recall').all()){await d.locator('summary').click();await expect(d.locator('p')).toBeVisible();await d.locator('summary').click();}
 await page.locator('.academy-reference').first().locator(':scope > summary').click();await expect(page.locator('.academy-reference').first()).toHaveAttribute('open','');
 await expect(page.locator('.academy-reference').first().locator('figure.mermaid')).toBeVisible();
 await page.locator('#theme').click();await expect(page.locator('html')).toHaveAttribute('data-theme','dark');
 await page.setViewportSize({width:390,height:844});expect(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1)).toBe(true);
});
test('Chapter 1 Article Views practice checks every fixture',async({page})=>{
 test.setTimeout(120000);await page.goto(base+'practice.html?id=BC-01-011');await expect(page.locator('.academy-fixture.blue').nth(1).locator('tbody tr')).toHaveCount(5,{timeout:60000});
 await page.locator('#practice-workspace textarea').fill('SELECT DISTINCT author_id AS id FROM Views WHERE author_id=viewer_id ORDER BY id;');
 await page.getByRole('button',{name:'Check all public fixtures'}).click();await expect(page.locator('#practice-workspace [role=status]')).toContainText('3 / 3 public fixtures matched',{timeout:60000});
});

test('All executable practice fixtures support real schema inspection',async({page})=>{test.setTimeout(180000);await page.goto(base+'practice.html?id=PNP-P001');await expect(page.locator('.fixture-data .academy-fixture')).toHaveCount(3,{timeout:60000});await page.getByLabel('Input test case').selectOption('1');await expect(page.locator('.fixture-data .academy-fixture.blue').nth(1).locator('tbody tr')).toHaveCount(3);await expect(page.locator('a[href*="github.com"]')).toHaveCount(0);});

test('P049 submitted solution tabs execute a real intermediate stage',async({page})=>{test.setTimeout(120000);await page.goto(base+'practice.html?id=PNP-P049');await page.getByRole('tab',{name:'Step-by-Step Solution'}).click();await expect(page.getByRole('heading',{name:'Progressive explanation'})).toBeVisible({timeout:60000});await expect(page.locator('#solution-progressive .solution-card').filter({hasText:'Step 5 — Aggregate product sales'})).toBeVisible();const stage=page.locator('#solution-progressive .solution-card').filter({has:page.getByRole('heading',{name:'Step 5 — Aggregate product sales'})});await stage.getByRole('button',{name:'Execute this stage'}).click();await expect(stage.getByRole('status')).toContainText('7 rows',{timeout:30000});await expect(stage.locator('tbody tr')).toHaveCount(7);await page.getByRole('tab',{name:'SQL Execution Order'}).click();await expect(page.getByRole('heading',{name:'CTE 1 · product_sales'})).toBeVisible();await page.getByRole('tab',{name:'Practice',exact:true}).click();await expect(page.getByLabel('Your SQL query')).toBeVisible();});
