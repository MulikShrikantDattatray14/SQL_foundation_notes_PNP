import {getCurrentUser} from './auth.js';
import {firebaseConfig} from './firebase-config.js';
const byId=id=>document.getElementById(id);
let generation=0;
const fields=['chapters-done','problems-done','reviews-due','mastery-done'];
function reset(message){for(const id of fields)byId(id).textContent='—';byId('dashboard-status').textContent=message;byId('chapter-progress').removeAttribute('value');byId('chapter-progress').hidden=true;}
async function refresh(){
 const run=++generation,user=getCurrentUser();
 reset(user?'Loading personal progress…':'Sign in with Google to view your personal progress. No historical progress has been imported.');
 if(!user||!firebaseConfig)return;
 try{
  const [{getApp},{getFirestore,collection,getDocsFromServer}]=await Promise.all([import('https://www.gstatic.com/firebasejs/12.0.0/firebase-app.js'),import('https://www.gstatic.com/firebasejs/12.0.0/firebase-firestore.js')]);
  if(run!==generation||getCurrentUser()?.uid!==user.uid)return;
  const db=getFirestore(getApp());
  // Read only. Do not create records or infer solves from source inventory.
  const [chapters,reviews]=await Promise.all(['chapters','reviews'].map(name=>getDocsFromServer(collection(db,'users',user.uid,name))));
  if(run!==generation||getCurrentUser()?.uid!==user.uid)return;
  const ids=new Set(CHAPTERS.map(c=>c.id));
  const done=chapters.docs.filter(d=>ids.has(d.id)&&d.data().completed===true).length;
  const mastered=chapters.docs.filter(d=>ids.has(d.id)&&d.data().mastered===true).length;
  const due=reviews.docs.filter(d=>{const t=d.data().dueAt;return t&&typeof t.toMillis==='function'&&t.toMillis()<=Date.now();}).length;
  byId('chapters-done').textContent=done+' / '+ids.size;
  byId('mastery-done').textContent=mastered+' / '+ids.size;
  byId('reviews-due').textContent=String(due);
  byId('chapter-progress').max=ids.size;byId('chapter-progress').value=done;byId('chapter-progress').hidden=false;
  byId('dashboard-status').textContent='Personal records loaded. Problem-solving statistics await canonical question integration. No historical credit inferred.';
 }catch{if(run===generation)reset('Personal progress could not be loaded. Retry or check Firebase configuration.');}
}
document.addEventListener('portal-auth-change',refresh);
byId('refresh-dashboard').addEventListener('click',refresh);
refresh();
