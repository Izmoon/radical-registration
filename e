<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0">
<title>Universal Radical Registration</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body,html{height:100%;font-family:Roboto,sans-serif;background:linear-gradient(135deg,#00cfff,#00ffff);display:flex;justify-content:center;align-items:center;color:white;position:relative;overflow-x:hidden;}
.container{width:100%;max-width:500px;background:rgba(0,0,0,0.85);border-radius:15px;padding:40px;text-align:center;box-shadow:0 0 25px #00cfff,0 0 50px #00ffff;position:relative;overflow:hidden}
h1,h2{margin-bottom:20px;color:#00ffff;text-shadow:0 0 10px #00cfff}
p{margin-bottom:20px;color:#cceeff}
label{display:block;text-align:left;font-size:14px;color:#cceeff;margin:10px 0 5px}
input,select{width:100%;padding:16px;margin-bottom:15px;border-radius:10px;border:1px solid #00cfff;background:rgba(0,0,0,0.1);color:white;font-size:18px;outline:none}
select option{background-color:black;color:white}
button{width:48%;padding:16px;margin:5px 1%;border:none;border-radius:10px;background:#00cfff;color:white;font-size:18px;cursor:pointer;transition:all 0.3s ease}
button:hover{background:#00ffff;color:black}
.hidden{display:none;opacity:0;transform:translateX(50px);transition:all 0.5s ease}
.show{display:block;opacity:1;transform:translateX(0)}
#codeDisplay{color:#00ffff;text-shadow:0 0 5px #00cfff;font-size:28px;margin:10px 0}
#adminDataBlock{margin-top:15px;text-align:left;color:#ddd;background:rgba(255,255,255,0.03);padding:12px;border-radius:8px;font-size:16px}
#downloadBtn{width:60%;padding:14px;margin-top:15px;background:transparent;border:1px solid #00cfff;color:white;border-radius:5px;cursor:pointer;font-size:16px}
#downloadBtn:hover{background:#00ffff;color:black}

/* RESPONSIVO */
@media (max-width: 600px){
  .container{padding:30px;width:90%}
  input,select,button{font-size:20px;padding:18px}
  #codeDisplay{font-size:32px}
  #downloadBtn{font-size:18px;padding:16px}
}
</style>
</head>
<body>
<div class="container">

<!-- Tela 1 -->
<div id="tela1" class="show">
  <h1>Welcome!</h1>
  <p>Click below to start your registration</p>
  <button onclick="showScreen('tela2')">Start</button>
</div>

<!-- Tela 2 -->
<div id="tela2" class="hidden">
  <h2>Please answer the questions:</h2>
  <label for="nome">What is your name?</label>
  <input type="text" id="nome" placeholder="Enter your name">
  <label for="idade">How old are you?</label>
  <input type="number" id="idade" placeholder="Enter your age">
  <label for="job">Select your job:</label>
  <select id="job">
    <option value="">--Select your job--</option>
    <option value="developer">Developer</option>
    <option value="designer">Designer</option>
    <option value="teacher">Teacher</option>
    <option value="engineer">Engineer</option>
    <option value="student">Student</option>
    <option value="other">Others...</option>
  </select>
  <div>
    <button onclick="submitForm()">Submit</button>
    <button onclick="showScreen('tela1')">Back</button>
  </div>
</div>

<!-- Tela 3 -->
<div id="tela3" class="hidden">
  <h1>THANK YOU</h1>
  <p id="finalMessage">Your registration has been completed ✅</p>
  <p>Present this code at the reception:</p>
  <h2 id="codeDisplay"></h2>
  <button id="downloadBtn" onclick="downloadInfo()">Download Info</button>
  <div>
    <button onclick="showScreen('tela2')">Back</button>
    <button onclick="showScreen('tela1')">Start Over</button>
    <button onclick="showScreen('tela4')">Reception</button>
  </div>
</div>

<!-- Tela 4 - senha -->
<div id="tela4" class="hidden">
  <h2>Reception Login</h2>
  <p>Enter the password:</p>
  <input type="password" id="receptionPassword" placeholder="Enter password">
  <div>
    <button onclick="checkReceptionPassword()">Proceed</button>
    <button onclick="showScreen('tela3')">Back</button>
  </div>
  <div id="receptionResult"></div>
</div>

<!-- Tela 5 - inserir códigos -->
<div id="tela5" class="hidden">
  <h2>Enter Participant Codes</h2>
  <p>Type the registration code to see data:</p>
  <input type="text" id="lookupCode" placeholder="Enter code">
  <div>
    <button onclick="lookupByCode()">Lookup</button>
    <button onclick="showScreen('tela3')">Back</button>
  </div>
  <div id="lookupResult"></div>
</div>

<!-- Tela admin -->
<div id="telaAdmin" class="hidden">
  <h2>Registration Data</h2>
  <div id="adminDataBlock"></div>
  <div style="margin-top:12px;">
    <button onclick="showScreen('tela5')">Back</button>
  </div>
</div>

</div>

<script>
const BIN_ID = "68f6cea8ae596e708f20416d"; 
const API_KEY = "$2a$10$w7OLMip0Ua54omiJBs/6Gemr.Nq60.aP0m/zpRSnQ8cN6QgfoDsNS";
const BIN_URL = `https://api.jsonbin.io/v3/b/${BIN_ID}/latest`;

let currentUserData = {};

function showScreen(id){
  document.querySelectorAll('.container > div').forEach(div=>{
    div.classList.remove('show');
    div.classList.add('hidden');
  });
  const screen = document.getElementById(id);
  screen.classList.remove('hidden');
  setTimeout(()=>{screen.classList.add('show');},10); // animação suave
}

function generateCode(){ return String(Math.floor(10000+Math.random()*90000)); }

async function submitForm(){
  const nome=document.getElementById('nome').value.trim();
  const idade=document.getElementById('idade').value.trim();
  const job=document.getElementById('job').value;
  if(!nome||!idade||!job){alert("Please fill all fields!");return;}
  
  const code=generateCode();
  currentUserData={nome,idade,job,code};

  try {
    const resp = await fetch(BIN_URL,{headers:{"X-Master-Key":API_KEY}});
    const data = await resp.json();
    const users = (data.record && data.record.users) ? data.record.users : [];
    users.push(currentUserData);
    await fetch(`https://api.jsonbin.io/v3/b/${BIN_ID}`,{
      method:"PUT",
      headers:{"Content-Type":"application/json","X-Master-Key":API_KEY},
      body:JSON.stringify({users})
    });
  } catch(e){ alert("Error saving data online."); }

  document.getElementById('codeDisplay').textContent = code;
  document.getElementById('finalMessage').textContent = `Thank you, ${nome} (${idade} years old, ${job})!`;
  showScreen('tela3');
}

function checkReceptionPassword(){
  const pass = document.getElementById('receptionPassword').value.trim();
  const result = document.getElementById('receptionResult');
  if(pass === "FEIRA2025"){ result.innerHTML=""; showScreen('tela5'); } 
  else { result.innerHTML=`<p style="color:#f88">Incorrect password.</p>`; }
}

async function lookupByCode(){
  const code = document.getElementById('lookupCode').value.trim();
  const result = document.getElementById('lookupResult');
  result.innerHTML="";
  try {
    const resp = await fetch(BIN_URL,{headers:{"X-Master-Key":API_KEY}});
    const data = await resp.json();
    const users = (data.record && data.record.users) ? data.record.users : [];
    const found = users.find(u=>u.code===code);
    if(found){
      document.getElementById('adminDataBlock').innerHTML=
        `<p><b>Name:</b> ${found.nome}</p>
         <p><b>Age:</b> ${found.idade}</p>
         <p><b>Job:</b> ${found.job}</p>
         <p><b>Code:</b> ${found.code}</p>`;
      showScreen('telaAdmin');
    } else { result.innerHTML=`<p style="color:#f88">Code incorrect or not found.</p>`; }
  } catch(e){ alert("Error accessing online database."); }
}

function downloadInfo(){
  const dataStr=`Name: ${currentUserData.nome}\nAge: ${currentUserData.idade}\nJob: ${currentUserData.job}\nCode: ${currentUserData.code}`;
  const blob=new Blob([dataStr],{type:"text/plain;charset=utf-8"});
  const link=document.createElement("a");
  link.href=URL.createObjectURL(blob);
  link.download="registration_info.txt";
  link.click();
}
</script>
</body>
</html>
