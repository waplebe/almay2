const form = document.getElementById('form');
const input = document.getElementById('input');
const sendBtn = document.getElementById('send');
const messagesEl = document.getElementById('messages');
const welcomeEl = document.getElementById('welcome');

const messages = [];

function hideWelcome() {
  if (welcomeEl) welcomeEl.hidden = true;
}

function addMessage(role, content) {
  hideWelcome();
  const div = document.createElement('div');
  div.className = `msg ${role}`;
  div.setAttribute('role', 'article');
  div.innerHTML = `
    <span class="msg-role">${role === 'user' ? 'ты' : 'simbioz'}</span>
    <div class="msg-content">${escapeHtml(content)}</div>
  `;
  messagesEl.appendChild(div);
  div.scrollIntoView({ behavior: 'smooth', block: 'end' });
}

function escapeHtml(s) {
  const div = document.createElement('div');
  div.textContent = s;
  return div.innerHTML.replace(/\n/g, '<br>');
}

function setLoading(on) {
  sendBtn.disabled = on;
  if (on) {
    let el = document.querySelector('.typing');
    if (!el) {
      el = document.createElement('div');
      el.className = 'msg assistant typing-indicator';
      el.innerHTML = '<span class="msg-role">simbioz</span><div class="typing"><span></span><span></span><span></span></div>';
      el.setAttribute('aria-live', 'polite');
      messagesEl.appendChild(el);
      el.scrollIntoView({ behavior: 'smooth', block: 'end' });
    }
  } else {
    const typing = document.querySelector('.typing-indicator');
    if (typing) typing.remove();
  }
}

async function send() {
  const text = input.value.trim();
  if (!text) return;

  input.value = '';
  input.style.height = 'auto';
  messages.push({ role: 'user', content: text });
  addMessage('user', text);

  setLoading(true);

  try {
    const res = await fetch('/api/chat', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ messages }),
    });

    const data = await res.json();

    if (!res.ok) {
      addMessage('assistant', 'Тишина временно не отвечает. Попробуй снова или проверь соединение.');
      return;
    }

    const content = data.content?.trim() || '…';
    messages.push({ role: 'assistant', content });
    addMessage('assistant', content);
  } catch (e) {
    addMessage('assistant', 'Соединение потеряно. Верни внимание сюда и попробуй снова.');
  } finally {
    setLoading(false);
  }
}

form.addEventListener('submit', (e) => {
  e.preventDefault();
  send();
});

input.addEventListener('keydown', (e) => {
  if (e.key === 'Enter' && !e.shiftKey) {
    e.preventDefault();
    form.requestSubmit();
  }
});

input.addEventListener('input', () => {
  input.style.height = 'auto';
  input.style.height = Math.min(input.scrollHeight, 200) + 'px';
});
