import { firebaseConfig } from './firebase-config.js';
const login=document.getElementById('google-login'), logout=document.getElementById('google-logout'), status=document.getElementById('auth-status'), account=document.getElementById('account-name');
let current=null;
export const getCurrentUser=()=>current;
function render(user){current=user;account.textContent=user?(user.displayName||user.email||'Google account'):'';login.hidden=!!user;logout.hidden=!user;status.textContent=user?'Signed in with Google.':'Sign in to enable personal learning features.';document.dispatchEvent(new Event('portal-auth-change'));}
async function start(){
 if(!firebaseConfig || !['apiKey','authDomain','projectId','appId'].every(k=>typeof firebaseConfig[k]==='string'&&firebaseConfig[k].trim())){status.textContent='Google Sign-in is not configured yet.';return;}
 try{
 const [{initializeApp},{getAuth,GoogleAuthProvider,signInWithPopup,signOut,onAuthStateChanged,setPersistence,browserSessionPersistence,getIdTokenResult}]=await Promise.all([import('https://www.gstatic.com/firebasejs/12.0.0/firebase-app.js'),import('https://www.gstatic.com/firebasejs/12.0.0/firebase-auth.js')]);
 const auth=getAuth(initializeApp(firebaseConfig));await setPersistence(auth,browserSessionPersistence);
 const provider=new GoogleAuthProvider();provider.setCustomParameters({prompt:'select_account'});
 let busy=false, revision=0;
 onAuthStateChanged(auth,async user=>{const id=++revision;current=null;login.disabled=true;logout.disabled=true;try{if(user){const token=await getIdTokenResult(user);if(id!==revision)return;if(token.signInProvider!=='google.com'){await signOut(auth);return;}}if(id!==revision)return;render(user);login.disabled=busy;logout.disabled=busy;}catch{if(id!==revision)return;render(null);login.disabled=true;status.textContent='Account verification failed. Reload to retry.';}},()=>{render(null);login.disabled=true;status.textContent='Authentication unavailable. Reload to retry.';});
 login.addEventListener('click',async()=>{if(busy)return;busy=true;login.disabled=true;status.textContent='Opening Google Sign-in…';try{await signInWithPopup(auth,provider);}catch(e){status.textContent=e.code==='auth/popup-blocked'?'Allow popups for this site and retry.':e.code==='auth/popup-closed-by-user'?'Sign-in cancelled.':'Google Sign-in failed. Please retry.';}finally{busy=false;login.disabled=false;logout.disabled=false;}});
 logout.addEventListener('click',async()=>{if(busy)return;busy=true;logout.disabled=true;try{await signOut(auth);}catch{status.textContent='Sign-out failed. Please retry.';}finally{busy=false;logout.disabled=false;login.disabled=false;}});
 }catch{status.textContent='Authentication could not initialize. Reload to retry.';login.disabled=true;}
}
start();
