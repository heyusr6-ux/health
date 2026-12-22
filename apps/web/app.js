const toast = document.getElementById('toast');
let toastTimer;
function notify(message){toast.textContent=message;toast.classList.add('show');clearTimeout(toastTimer);toastTimer=setTimeout(()=>toast.classList.remove('show'),2600)}
document.querySelectorAll('[data-dose]').forEach(button=>button.addEventListener('click',()=>{const taken=button.classList.toggle('done');button.textContent=taken?'Taken ✓':'Mark taken';notify(taken?'Dose marked as taken.':'Dose moved back to pending.')})); 
document.getElementById('checkinBtn').addEventListener('click',()=>notify('Daily check-in is ready for the next feature build.'));
document.getElementById('startCheckin').addEventListener('click',()=>notify('Your daily check-in is being prepared.'));
document.getElementById('menuBtn').addEventListener('click',()=>document.getElementById('sidebar').classList.toggle('open'));
document.querySelectorAll('.nav-link').forEach(link=>link.addEventListener('click',()=>{document.querySelectorAll('.nav-link').forEach(item=>item.classList.remove('active'));link.classList.add('active');document.getElementById('sidebar').classList.remove('open')}));
