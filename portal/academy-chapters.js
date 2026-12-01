// Additive all-chapter academy layout. Keep every source node, including supplements.
import {makeLab} from './academy-labs.js';
const guide={"10":["CASE creates conditional values; aggregation turns those values into metrics.","CASE is a decision tree wearing a SQL suit.","What happens when COUNT(CASE ... ELSE 0 END) sees a zero?","Zero is non-NULL, so it counts it."],"11":["Combine or compare result sets vertically; align columns by position.","UNION ALL welcomes duplicates; UNION checks the guest list.","Which operator retains duplicates?","UNION ALL."],"12":["Window aggregates calculate across related rows without collapsing them.","Everyone keeps their report card, with a team total attached.","Does PARTITION BY collapse individual rows?","No."],"13":["Choose a ranking function based on ties and deterministic ordering.","A tied race can have shared medals or unique lane numbers.","Which ranking function has no gaps after ties?","DENSE_RANK."],"14":["Navigate previous and next rows, choose frames, and understand distributions.","LAG is the rear-view mirror; LEAD looks ahead.","Why can LAST_VALUE be surprising?","The window frame may end at the current row."],"15":["Use explicit calendar boundaries, date spines and consistent time conventions.","Calendars are full of traps; February is the final boss.","Why prefer half-open date ranges?","They avoid overlapping boundaries and include timestamps correctly."],"16":["Solve advanced business problems by fixing grain, ordering and edge cases first.","A fancy query cannot rescue a fuzzy requirement.","What should you establish before writing a retention query?","Cohort definition, time grain, eligibility and denominator."],"02":["Types describe values; constraints protect quality.","A database is not a junk drawer: decide what fits before putting it in.","Which rule prevents a missing required value?","NOT NULL."],"03":["Create the schema, insert records, then test the rules.","Build the shelf before loading the books.","Why list columns in INSERT?","It makes the value-to-column mapping explicit."],"04":["Import clean data, choose columns, filter rows and summarise.","A WHERE clause is a bouncer with a very specific guest list.","Does COUNT(column) count NULL?","No; COUNT(*) counts rows."],"05":["Clean strings and handle conversions and missing values deliberately.","TRIM is the haircut your messy strings needed.","Does COALESCE return the first non-NULL value?","Yes."],"06":["Extract useful pieces of text and choose the correct grouping grain.","GROUP BY is a team meeting: one result per group.","What decides the output grain of a grouped query?","The grouping keys."],"07":["Join along real relationships and verify the resulting grain.","Matching city names is not a marriage certificate.","Why inspect keys before joining?","To avoid incorrect matches and unexpected row multiplication."],"08":["Predict join cardinality, especially when keys repeat.","Duplicate keys multiply like party guests bringing plus-ones.","If a key occurs twice on one side and three times on the other, how many inner matches?","Six."],"09":["Break a complex query into named intermediate results.","A CTE is a named checkpoint, not automatically a speed boost.","Does a CTE automatically improve performance?","No; inspect the execution plan."]};
const E=(tag,text,cls)=>{const e=document.createElement(tag);if(text!==undefined)e.textContent=text;if(cls)e.className=cls;return e};
export function mountChapter(content,id){
 const g=guide[id];if(!g)return;
 const heads=[...content.children].filter(n=>n.tagName==='H2'||(n.tagName==='H1'&&n!==content.firstElementChild));
 if(!heads.length)return;
 const groups=heads.map((h,i)=>{const items=[];for(let n=h.nextSibling;n&&n!==heads[i+1];n=n.nextSibling)items.push(n);return items});
 content.classList.add('academy-pilot');
 const intro=E('div',undefined,'academy-intro');intro.append(E('p','SQL MASTERY · CHAPTER '+id,'eyebrow'),E('h2',g[0]),E('p',g[1],'academy-analogy'));
 const link=E('a','Explore SQL practice →','practice-nav');link.href='practice.html';intro.append(link);heads[0].before(intro);const lab=makeLab(id);if(lab)intro.after(lab);
 for(let i=0;i<heads.length;i++){
  const h=heads[i],items=groups[i],section=E('section',undefined,'academy-lesson');section.dataset.lesson=String(i+1);h.before(section);section.append(h);
  // Keep the opening explanation, diagrams, tables, worked SQL and revision notes visible.
  // Only subsequent narrative runs are collapsed, never discarded.
  let visibleIntro=false,details=null;
  for(const n of items){
   const tag=n.nodeName;const important=['PRE','TABLE','BLOCKQUOTE','H3','H4','H5','UL','OL','HR'].includes(tag)||n.querySelector?.('pre,table,img');
   if(important||(!visibleIntro&&tag==='P')){section.append(n);details=null;if(tag==='P')visibleIntro=true;continue;}
   if(tag==='#text'&&!n.textContent.trim()){section.append(n);continue;}
   if(!details){details=E('details',undefined,'academy-reference');details.append(E('summary','More explanation / original details'));section.append(details);}
   details.append(n);
  }
 }
 const recall=E('details',undefined,'academy-recall');recall.append(E('summary','Chapter checkpoint · '+g[2]),E('p',g[3]));content.append(recall);
}
