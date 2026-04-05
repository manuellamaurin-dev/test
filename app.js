/* ===== STATE ===== */
const STATE = {
    currentUser: null,
    users: [],
    matches: [],
    conversations: {},
    seenProfiles: [],
    currentCardIndex: 0,
    currentMatchForChat: null,
    filters: { ageMin: 18, ageMax: 50, distance: 50 },
    selectedInterests: [],
    avatarDataUrl: null,
};

/* ===== SAMPLE PROFILES ===== */
const SAMPLE_PROFILES = [
    {
        id: 'u1', name: 'Sophie', age: 26, city: 'Paris', emoji: '👩‍🎨',
        bio: 'Artiste peintre le jour, cinéphile la nuit. J\'adore les cafés parisiens et les longues balades le weekend.',
        orientation: 'lesbienne', looking: 'relation', distance: 5,
        interests: ['Art', 'Cinéma', 'Yoga', 'Cuisine'],
    },
    {
        id: 'u2', name: 'Camille', age: 30, city: 'Lyon', emoji: '👩‍💻',
        bio: 'Dev front-end passionnée. Fan de jazz et de randonnée. Je cherche quelqu\'un avec qui partager des aventures.',
        orientation: 'bisexuelle', looking: 'casual', distance: 12,
        interests: ['Tech', 'Musique', 'Randonnée', 'Voyage'],
    },
    {
        id: 'u3', name: 'Léa', age: 23, city: 'Bordeaux', emoji: '🌸',
        bio: 'Étudiante en lettres, amoureuse des livres et des aubes sur la Garonne. La poésie dans tout ce que je fais.',
        orientation: 'queer', looking: 'friends', distance: 8,
        interests: ['Littérature', 'Poésie', 'Photographie', 'Café'],
    },
    {
        id: 'u4', name: 'Aïcha', age: 28, city: 'Marseille', emoji: '🌺',
        bio: 'Médecin en formation. La mer comme oxygène. J\'aime cuisiner et danser jusqu\'au bout de la nuit.',
        orientation: 'lesbienne', looking: 'relation', distance: 3,
        interests: ['Danse', 'Natation', 'Cuisine', 'Voyage'],
    },
    {
        id: 'u5', name: 'Inès', age: 32, city: 'Nantes', emoji: '🎶',
        bio: 'Musicienne professionnelle. Guitare et piano. Je cherche quelqu\'un de sincère et curieux du monde.',
        orientation: 'pansexuelle', looking: 'relation', distance: 20,
        interests: ['Musique', 'Concerts', 'Surf', 'Philosophie'],
    },
    {
        id: 'u6', name: 'Julie', age: 25, city: 'Toulouse', emoji: '🌻',
        bio: 'Sportive dans l\'âme, coach de fitness le matin et foodie le soir. La vie est trop courte pour les régimes !',
        orientation: 'bisexuelle', looking: 'casual', distance: 7,
        interests: ['Sport', 'Gastronomie', 'Yoga', 'Voyage'],
    },
    {
        id: 'u7', name: 'Zoé', age: 29, city: 'Strasbourg', emoji: '🦋',
        bio: 'Photographe freelance. J\'attrape des instants de beauté ordinaire. Les marchés de Noël et le vin chaud.',
        orientation: 'lesbienne', looking: 'relation', distance: 15,
        interests: ['Photographie', 'Art', 'Voyages', 'Lecture'],
    },
    {
        id: 'u8', name: 'Marie', age: 27, city: 'Lille', emoji: '🌿',
        bio: 'Botaniste passionnée, jardinière urbaine. Je parle aux plantes (elles me répondent parfois).',
        orientation: 'queer', looking: 'unsure', distance: 6,
        interests: ['Nature', 'Jardinage', 'Vélo', 'Podcast'],
    },
];

const INTERESTS = [
    'Art', 'Cinéma', 'Musique', 'Voyage', 'Sport', 'Cuisine', 'Lecture',
    'Photographie', 'Yoga', 'Danse', 'Nature', 'Tech', 'Gaming', 'Mode',
    'Café', 'Concerts', 'Randonnée', 'Natation', 'Philosophie', 'Séries',
];

/* ===== PERSISTENCE ===== */
function save() {
    localStorage.setItem('sappho_state', JSON.stringify({
        currentUser: STATE.currentUser,
        users: STATE.users,
        matches: STATE.matches,
        conversations: STATE.conversations,
        seenProfiles: STATE.seenProfiles,
        filters: STATE.filters,
    }));
}

function load() {
    const raw = localStorage.getItem('sappho_state');
    if (!raw) return;
    const data = JSON.parse(raw);
    Object.assign(STATE, data);
}

/* ===== NAVIGATION ===== */
function showPage(pageId) {
    document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
    document.getElementById(pageId).classList.add('active');
}

function switchTab(tab) {
    document.querySelectorAll('.tab-content').forEach(t => t.classList.remove('active'));
    document.querySelectorAll('.nav-item').forEach(n => n.classList.remove('active'));
    document.getElementById('tab-' + tab).classList.add('active');
    document.querySelector(`[data-tab="${tab}"]`).classList.add('active');

    if (tab === 'discover') renderCards();
    if (tab === 'matches') renderMatches();
    if (tab === 'messages') renderConversations();
    if (tab === 'profile') renderProfileView();
}

/* ===== AUTH ===== */
function handleRegister(e) {
    e.preventDefault();
    const name = document.getElementById('reg-name').value.trim();
    const email = document.getElementById('reg-email').value.trim();
    const password = document.getElementById('reg-password').value;
    const dob = document.getElementById('reg-age').value;

    if (STATE.users.find(u => u.email === email)) {
        showToast('Email déjà utilisé');
        return;
    }

    const age = Math.floor((new Date() - new Date(dob)) / (365.25 * 24 * 3600 * 1000));
    if (age < 18) { showToast('Vous devez avoir 18 ans minimum'); return; }

    const user = {
        id: 'me_' + Date.now(),
        name, email, password, age,
        city: '', bio: '', orientation: 'lesbienne', looking: 'relation',
        interests: [], emoji: '🌸', avatar: null,
    };
    STATE.users.push(user);
    STATE.currentUser = user;
    save();
    renderInterestsGrid();
    showPage('page-profile-setup');
}

function handleLogin(e) {
    e.preventDefault();
    const email = document.getElementById('login-email').value.trim();
    const password = document.getElementById('login-password').value;
    const user = STATE.users.find(u => u.email === email && u.password === password);
    if (!user) { showToast('Email ou mot de passe incorrect'); return; }
    STATE.currentUser = user;
    save();
    enterApp();
}

function handleLogout() {
    STATE.currentUser = null;
    save();
    showPage('page-landing');
}

/* ===== PROFILE SETUP ===== */
function renderInterestsGrid() {
    const grid = document.getElementById('interests-grid');
    grid.innerHTML = '';
    INTERESTS.forEach(interest => {
        const tag = document.createElement('div');
        tag.className = 'interest-tag';
        tag.textContent = interest;
        tag.onclick = () => toggleInterest(tag, interest);
        grid.appendChild(tag);
    });
}

function toggleInterest(el, interest) {
    const idx = STATE.selectedInterests.indexOf(interest);
    if (idx === -1) {
        if (STATE.selectedInterests.length >= 8) { showToast('Maximum 8 centres d\'intérêt'); return; }
        STATE.selectedInterests.push(interest);
        el.classList.add('selected');
    } else {
        STATE.selectedInterests.splice(idx, 1);
        el.classList.remove('selected');
    }
}

function previewAvatar(e) {
    const file = e.target.files[0];
    if (!file) return;
    const reader = new FileReader();
    reader.onload = (ev) => {
        STATE.avatarDataUrl = ev.target.result;
        const preview = document.getElementById('avatar-preview');
        preview.innerHTML = `<img src="${ev.target.result}" alt="avatar">`;
    };
    reader.readAsDataURL(file);
}

function handleProfileSetup(e) {
    e.preventDefault();
    const user = STATE.currentUser;
    user.bio = document.getElementById('profile-bio').value;
    user.city = document.getElementById('profile-city').value;
    user.orientation = document.getElementById('profile-orientation').value;
    user.looking = document.getElementById('profile-looking').value;
    user.interests = [...STATE.selectedInterests];
    if (STATE.avatarDataUrl) user.avatar = STATE.avatarDataUrl;

    // Sync in users array
    const idx = STATE.users.findIndex(u => u.id === user.id);
    if (idx !== -1) STATE.users[idx] = user;

    save();
    enterApp();
}

/* ===== ENTER APP ===== */
function enterApp() {
    showPage('page-app');
    switchTab('discover');
    updateBadges();
}

/* ===== CARDS / DISCOVER ===== */
let dragState = null;

function getAvailableProfiles() {
    return SAMPLE_PROFILES.filter(p => !STATE.seenProfiles.includes(p.id));
}

function renderCards() {
    const stack = document.getElementById('card-stack');
    const noMore = document.getElementById('no-more-cards');
    const actions = document.getElementById('swipe-actions');
    const profiles = getAvailableProfiles();

    stack.innerHTML = '';

    if (profiles.length === 0) {
        stack.style.display = 'none';
        noMore.style.display = 'flex';
        actions.style.display = 'none';
        return;
    }

    stack.style.display = 'block';
    noMore.style.display = 'none';
    actions.style.display = 'flex';

    // Render up to 3 cards (back to front)
    const visible = profiles.slice(0, 3).reverse();
    visible.forEach((profile, i) => {
        const card = createCard(profile, i === visible.length - 1);
        stack.appendChild(card);
    });
}

function createCard(profile, isTop) {
    const card = document.createElement('div');
    card.className = 'profile-card';
    card.dataset.id = profile.id;

    const bgContent = profile.avatar
        ? `<img class="card-image" src="${profile.avatar}" alt="${profile.name}">`
        : `<div class="card-image" style="background: linear-gradient(135deg, #ffd6e8, #d6bfff)"><span style="font-size:120px">${profile.emoji}</span></div>`;

    const tags = profile.interests.slice(0, 3).map(i => `<span class="card-tag">${i}</span>`).join('');

    card.innerHTML = `
        ${bgContent}
        <div class="card-gradient"></div>
        <div class="card-info">
            <div class="card-name">${profile.name} <span class="card-age">${profile.age}</span></div>
            <div class="card-location">📍 ${profile.city} · à ${profile.distance} km</div>
            <div class="card-tags">${tags}</div>
        </div>
        <div class="card-like-indicator">LIKE</div>
        <div class="card-pass-indicator">PASS</div>
        <div class="card-superlike-indicator">SUPER</div>
    `;

    if (isTop) setupCardDrag(card, profile);
    return card;
}

function setupCardDrag(card, profile) {
    let startX, startY, currentX = 0, currentY = 0, isDragging = false;

    const onStart = (x, y) => {
        startX = x; startY = y; isDragging = true;
        card.style.transition = 'none';
    };

    const onMove = (x, y) => {
        if (!isDragging) return;
        currentX = x - startX;
        currentY = y - startY;
        const rotate = currentX * 0.08;
        card.style.transform = `translate(${currentX}px, ${currentY}px) rotate(${rotate}deg)`;

        const like = card.querySelector('.card-like-indicator');
        const pass = card.querySelector('.card-pass-indicator');
        const superlike = card.querySelector('.card-superlike-indicator');

        const threshold = 50;
        if (currentX > threshold) {
            like.style.opacity = Math.min((currentX - threshold) / 60, 1);
            pass.style.opacity = 0;
            superlike.style.opacity = 0;
        } else if (currentX < -threshold) {
            pass.style.opacity = Math.min((-currentX - threshold) / 60, 1);
            like.style.opacity = 0;
            superlike.style.opacity = 0;
        } else if (currentY < -threshold) {
            superlike.style.opacity = Math.min((-currentY - threshold) / 60, 1);
            like.style.opacity = 0;
            pass.style.opacity = 0;
        } else {
            like.style.opacity = 0;
            pass.style.opacity = 0;
            superlike.style.opacity = 0;
        }
    };

    const onEnd = () => {
        if (!isDragging) return;
        isDragging = false;
        card.style.transition = 'transform 0.3s ease';

        if (currentX > 80) {
            doLike(card, profile);
        } else if (currentX < -80) {
            doPass(card, profile);
        } else if (currentY < -100) {
            doSuperLike(card, profile);
        } else {
            card.style.transform = '';
        }
        currentX = 0; currentY = 0;
    };

    // Mouse events
    card.addEventListener('mousedown', e => { onStart(e.clientX, e.clientY); e.preventDefault(); });
    document.addEventListener('mousemove', e => onMove(e.clientX, e.clientY));
    document.addEventListener('mouseup', onEnd);

    // Touch events
    card.addEventListener('touchstart', e => { onStart(e.touches[0].clientX, e.touches[0].clientY); }, { passive: true });
    card.addEventListener('touchmove', e => { onMove(e.touches[0].clientX, e.touches[0].clientY); e.preventDefault(); }, { passive: false });
    card.addEventListener('touchend', onEnd);
}

function doLike(card, profile) {
    card.classList.add('swiping-right');
    STATE.seenProfiles.push(profile.id);
    setTimeout(() => {
        checkMatch(profile);
        renderCards();
    }, 380);
    save();
}

function doPass(card, profile) {
    card.classList.add('swiping-left');
    STATE.seenProfiles.push(profile.id);
    setTimeout(() => renderCards(), 380);
    save();
}

function doSuperLike(card, profile) {
    card.classList.add('swiping-up');
    STATE.seenProfiles.push(profile.id);
    setTimeout(() => {
        checkMatch(profile, true);
        renderCards();
    }, 380);
    save();
}

function swipeRight() {
    const top = getTopCard();
    if (!top) return;
    top.card.style.transition = 'transform 0.4s ease';
    top.card.style.transform = 'translateX(140%) rotate(25deg)';
    STATE.seenProfiles.push(top.profile.id);
    setTimeout(() => {
        checkMatch(top.profile);
        renderCards();
    }, 380);
    save();
}

function swipeLeft() {
    const top = getTopCard();
    if (!top) return;
    top.card.style.transition = 'transform 0.4s ease';
    top.card.style.transform = 'translateX(-140%) rotate(-25deg)';
    STATE.seenProfiles.push(top.profile.id);
    setTimeout(() => renderCards(), 380);
    save();
}

function superLike() {
    const top = getTopCard();
    if (!top) return;
    top.card.style.transition = 'transform 0.4s ease';
    top.card.style.transform = 'translateY(-140%) scale(0.8)';
    STATE.seenProfiles.push(top.profile.id);
    setTimeout(() => {
        checkMatch(top.profile, true);
        renderCards();
    }, 380);
    save();
}

function getTopCard() {
    const stack = document.getElementById('card-stack');
    const cards = stack.querySelectorAll('.profile-card');
    if (!cards.length) return null;
    const card = cards[cards.length - 1];
    const profile = SAMPLE_PROFILES.find(p => p.id === card.dataset.id);
    return { card, profile };
}

function resetDiscovery() {
    STATE.seenProfiles = [];
    save();
    renderCards();
}

/* ===== MATCHING ===== */
function checkMatch(profile, superliked = false) {
    // 60% chance of match (100% on superlike)
    const matched = superliked || Math.random() < 0.6;
    if (!matched) return;

    if (!STATE.matches.find(m => m.id === profile.id)) {
        STATE.matches.push(profile);
        if (!STATE.conversations[profile.id]) STATE.conversations[profile.id] = [];
        save();
        showMatchModal(profile);
        updateBadges();
    }
}

function showMatchModal(profile) {
    STATE.currentMatchForChat = profile;
    document.getElementById('match-modal-text').textContent =
        `Vous et ${profile.name} vous êtes mutuellement likées !`;

    const avatarsEl = document.getElementById('match-modal-avatars');
    const myUser = STATE.currentUser;
    const myAvatarHtml = myUser.avatar
        ? `<img src="${myUser.avatar}" alt="moi">`
        : `<span>${myUser.emoji || '🌸'}</span>`;
    const theirAvatarHtml = profile.avatar
        ? `<img src="${profile.avatar}" alt="${profile.name}">`
        : `<span>${profile.emoji}</span>`;

    avatarsEl.innerHTML = `
        <div class="match-modal-avatar">${myAvatarHtml}</div>
        <div class="match-modal-avatar">${theirAvatarHtml}</div>
    `;

    document.getElementById('match-modal').style.display = 'flex';
}

function closeMatchModal() {
    document.getElementById('match-modal').style.display = 'none';
}

function openChatFromMatch() {
    closeMatchModal();
    if (STATE.currentMatchForChat) openChat(STATE.currentMatchForChat);
}

/* ===== CHAT ===== */
function openChat(profile) {
    STATE.currentMatchForChat = profile;

    const chatUserInfo = document.getElementById('chat-user-info');
    const avatarEl = chatUserInfo.querySelector('.chat-avatar');
    const nameEl = chatUserInfo.querySelector('.chat-username');

    avatarEl.innerHTML = profile.avatar
        ? `<img src="${profile.avatar}" alt="${profile.name}">`
        : profile.emoji;
    nameEl.textContent = profile.name;

    renderChatMessages(profile.id);
    showPage('page-chat');

    // Auto-reply after delay if conversation is new
    const msgs = STATE.conversations[profile.id] || [];
    if (msgs.length === 0) {
        setTimeout(() => {
            addMessage(profile.id, getSampleGreeting(profile), 'in');
        }, 1000);
    }
}

function closeChat() {
    showPage('page-app');
    renderConversations();
}

function sendMessage(e) {
    e.preventDefault();
    const input = document.getElementById('chat-input');
    const text = input.value.trim();
    if (!text || !STATE.currentMatchForChat) return;

    addMessage(STATE.currentMatchForChat.id, text, 'out');
    input.value = '';

    // Auto reply
    setTimeout(() => {
        const reply = getAutoReply(STATE.currentMatchForChat);
        addMessage(STATE.currentMatchForChat.id, reply, 'in');
    }, 1200 + Math.random() * 1500);
}

function addMessage(profileId, text, direction) {
    if (!STATE.conversations[profileId]) STATE.conversations[profileId] = [];
    const msg = { text, direction, time: new Date().toISOString() };
    STATE.conversations[profileId].push(msg);
    save();
    renderChatMessages(profileId);
    updateBadges();
}

function renderChatMessages(profileId) {
    const container = document.getElementById('chat-messages');
    const msgs = STATE.conversations[profileId] || [];
    container.innerHTML = '';

    if (msgs.length === 0) {
        container.innerHTML = `<div class="chat-day-label">Aujourd'hui</div>`;
        return;
    }

    let lastDate = '';
    msgs.forEach(msg => {
        const date = new Date(msg.time).toLocaleDateString('fr-FR', { day: 'numeric', month: 'long' });
        if (date !== lastDate) {
            const label = document.createElement('div');
            label.className = 'chat-day-label';
            label.textContent = date;
            container.appendChild(label);
            lastDate = date;
        }

        const el = document.createElement('div');
        el.className = `message message-${msg.direction}`;
        const time = new Date(msg.time).toLocaleTimeString('fr-FR', { hour: '2-digit', minute: '2-digit' });
        el.innerHTML = `${escapeHtml(msg.text)}<span class="message-time">${time}</span>`;
        container.appendChild(el);
    });

    container.scrollTop = container.scrollHeight;
}

function getSampleGreeting(profile) {
    const greetings = [
        `Coucou ! Ravie de te retrouver ici 😊`,
        `Hey ! J'ai vu que tu t'intéresses à ${profile.interests[0]} aussi, c'est cool !`,
        `Bonjour ! Comment tu vas ? 🌸`,
        `Salut ! Super de matcher ensemble !`,
        `Hello ! Tu es de ${profile.city} ? C'est une ville que j'adore !`,
    ];
    return greetings[Math.floor(Math.random() * greetings.length)];
}

function getAutoReply(profile) {
    const replies = [
        `Haha oui tout à fait ! Et toi, qu'est-ce que tu fais dans la vie ?`,
        `C'est marrant que tu dises ça ! Moi aussi j'adore ${profile.interests[Math.floor(Math.random() * profile.interests.length)]} 😄`,
        `Oh super ! On devrait en parler autour d'un café peut-être ?`,
        `Totalement d'accord avec toi ! 😊`,
        `Haha c'est drôle, je pensais exactement la même chose !`,
        `Ah bon ? Tu m'en diras plus... 👀`,
        `Excellente idée ! J'adore cette façon de penser.`,
        `Exactement ce que je ressentais aussi. On a l'air de bien s'entendre !`,
    ];
    return replies[Math.floor(Math.random() * replies.length)];
}

/* ===== MATCHES VIEW ===== */
function renderMatches() {
    const container = document.getElementById('matches-list');
    const noMatches = document.getElementById('no-matches');

    if (STATE.matches.length === 0) {
        noMatches.style.display = 'flex';
        return;
    }
    noMatches.style.display = 'none';

    container.innerHTML = '';

    const title = document.createElement('div');
    title.className = 'matches-section-title';
    title.textContent = `${STATE.matches.length} Match${STATE.matches.length > 1 ? 's' : ''}`;
    container.appendChild(title);

    const scroll = document.createElement('div');
    scroll.className = 'matches-scroll';

    STATE.matches.forEach(profile => {
        const bubble = document.createElement('div');
        bubble.className = 'match-bubble';
        const avatarHtml = profile.avatar
            ? `<img src="${profile.avatar}" alt="${profile.name}">`
            : profile.emoji;
        bubble.innerHTML = `
            <div class="match-avatar">${avatarHtml}</div>
            <div class="match-name">${profile.name}</div>
        `;
        bubble.onclick = () => openChat(profile);
        scroll.appendChild(bubble);
    });

    container.appendChild(scroll);
}

/* ===== CONVERSATIONS VIEW ===== */
function renderConversations() {
    const container = document.getElementById('conversations-list');
    const noMsg = document.getElementById('no-messages');

    const withMessages = STATE.matches.filter(p => STATE.conversations[p.id]?.length > 0);

    if (withMessages.length === 0) {
        noMsg.style.display = 'flex';
        container.innerHTML = '';
        container.appendChild(noMsg);
        return;
    }

    noMsg.style.display = 'none';
    container.innerHTML = '';

    withMessages.forEach(profile => {
        const msgs = STATE.conversations[profile.id];
        const last = msgs[msgs.length - 1];
        const time = new Date(last.time).toLocaleTimeString('fr-FR', { hour: '2-digit', minute: '2-digit' });
        const unreadCount = msgs.filter(m => m.direction === 'in' && !m.read).length;

        const item = document.createElement('div');
        item.className = 'conversation-item';

        const avatarHtml = profile.avatar
            ? `<img src="${profile.avatar}" alt="${profile.name}">`
            : profile.emoji;

        item.innerHTML = `
            <div class="conv-avatar">${avatarHtml}</div>
            <div class="conv-info">
                <div class="conv-name">${profile.name}</div>
                <div class="conv-preview">${last.direction === 'out' ? 'Vous : ' : ''}${escapeHtml(last.text)}</div>
            </div>
            <div class="conv-meta">
                <div class="conv-time">${time}</div>
                ${unreadCount > 0 ? `<div class="conv-unread">${unreadCount}</div>` : ''}
            </div>
        `;
        item.onclick = () => openChat(profile);
        container.appendChild(item);
    });
}

/* ===== PROFILE VIEW ===== */
function renderProfileView() {
    const user = STATE.currentUser;
    if (!user) return;
    const container = document.getElementById('profile-view');

    const avatarHtml = user.avatar
        ? `<img src="${user.avatar}" alt="${user.name}">`
        : user.emoji || '🌸';

    const lookingLabels = {
        relation: 'Relation sérieuse', casual: 'Quelque chose de décontracté',
        friends: 'Nouvelles amies', unsure: 'Je ne sais pas encore',
    };

    const interestTags = (user.interests || []).map(i =>
        `<span class="interest-tag selected">${i}</span>`
    ).join('');

    container.innerHTML = `
        <div class="profile-cover">
            <div class="profile-avatar-wrap">
                <div class="profile-avatar-big">${avatarHtml}</div>
            </div>
        </div>
        <div class="profile-info-section">
            <div class="profile-name">${user.name}, ${user.age} ans</div>
            <div class="profile-city">📍 ${user.city || 'Ville non renseignée'}</div>
            <div class="profile-chips">
                <span class="profile-chip">${capitalise(user.orientation || 'Lesbienne')}</span>
                <span class="profile-chip">${lookingLabels[user.looking] || 'Relation sérieuse'}</span>
            </div>
        </div>
        ${user.bio ? `
        <div class="profile-bio-section">
            <h4>À propos</h4>
            <p>${escapeHtml(user.bio)}</p>
        </div>` : ''}
        ${user.interests?.length ? `
        <div class="profile-interests-section">
            <h4>Centres d'intérêt</h4>
            <div class="profile-interests-list">${interestTags}</div>
        </div>` : ''}
        <div class="profile-actions-section">
            <button class="btn btn-outline btn-full" onclick="editProfile()">Modifier mon profil</button>
            <button class="btn-danger" onclick="handleLogout()">Se déconnecter</button>
        </div>
    `;
}

function editProfile() {
    const user = STATE.currentUser;
    STATE.selectedInterests = [...(user.interests || [])];
    STATE.avatarDataUrl = user.avatar || null;
    renderInterestsGrid();

    // Pre-fill form
    setTimeout(() => {
        const bio = document.getElementById('profile-bio');
        const city = document.getElementById('profile-city');
        const ori = document.getElementById('profile-orientation');
        const look = document.getElementById('profile-looking');
        if (bio) bio.value = user.bio || '';
        if (city) city.value = user.city || '';
        if (ori) ori.value = user.orientation || 'lesbienne';
        if (look) look.value = user.looking || 'relation';

        if (user.avatar) {
            const preview = document.getElementById('avatar-preview');
            if (preview) preview.innerHTML = `<img src="${user.avatar}" alt="avatar">`;
        }

        // Re-select interests
        document.querySelectorAll('.interest-tag').forEach(tag => {
            if (STATE.selectedInterests.includes(tag.textContent)) tag.classList.add('selected');
        });
    }, 50);

    showPage('page-profile-setup');
}

/* ===== FILTERS ===== */
function showFilters() { document.getElementById('filter-modal').style.display = 'flex'; }
function closeFilters() { document.getElementById('filter-modal').style.display = 'none'; }

function applyFilters() {
    STATE.filters.ageMin = parseInt(document.getElementById('filter-age-min').value);
    STATE.filters.ageMax = parseInt(document.getElementById('filter-age-max').value);
    STATE.filters.distance = parseInt(document.getElementById('filter-distance').value);
    save();
    closeFilters();
    renderCards();
    showToast('Filtres appliqués');
}

/* ===== BADGES ===== */
function updateBadges() {
    const matchBadge = document.getElementById('match-badge');
    const msgBadge = document.getElementById('msg-badge');

    const newMatches = STATE.matches.length;
    matchBadge.textContent = newMatches;
    matchBadge.style.display = newMatches > 0 ? 'flex' : 'none';

    const unreadMsgs = Object.values(STATE.conversations)
        .flat()
        .filter(m => m.direction === 'in' && !m.read).length;
    msgBadge.textContent = unreadMsgs;
    msgBadge.style.display = unreadMsgs > 0 ? 'flex' : 'none';
}

/* ===== TOAST ===== */
let toastTimeout;
function showToast(msg) {
    const toast = document.getElementById('toast');
    toast.textContent = msg;
    toast.classList.add('show');
    clearTimeout(toastTimeout);
    toastTimeout = setTimeout(() => toast.classList.remove('show'), 2500);
}

/* ===== UTILS ===== */
function escapeHtml(str) {
    return String(str)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;');
}

function capitalise(str) {
    return str.charAt(0).toUpperCase() + str.slice(1);
}

/* ===== INIT ===== */
function init() {
    load();
    if (STATE.currentUser) {
        enterApp();
    } else {
        showPage('page-landing');
    }
}

document.addEventListener('DOMContentLoaded', init);
