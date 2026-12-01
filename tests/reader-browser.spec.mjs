import { test, expect } from '@playwright/test';
import { readFileSync } from 'node:fs';
const base=process.env.PORTAL_URL||'http://127.0.0.1:8765/';
for(const id of Array.from({length:16},(_,i)=>String(i+1).padStart(2,'0'))){
 const source=readFileSync('Chapter-'+id+'/Notes.md','utf8');
 const count=[...source.matchAll(/\x60\x60\x60mermaid\s*\n[\s\S]*?\x60\x60\x60/g)].length;
 test('chapter '+id+' renders '+count+' diagrams',async({page})=>{
  await page.goto(base+'chapter.html?id='+id);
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
  for(const figure of await page.locator('figure.mermaid').all())expect(await figure.locator('svg text').first().isVisible()).toBe(true);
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
