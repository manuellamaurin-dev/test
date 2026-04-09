/* ===== STATE ===== */
const STATE = {
    currentUser: null,
    users: [],
    likedPosts: [],
};

/* ===== SAMPLE DATA ===== */
const SAFE_SPACES = [
    { id: 'sp1', name: 'Queer & Black Collective', city: 'London', type: 'Community', rating: 4.8, distance: '2.3 km', emoji: '&#127752;', color: '#6b21a8' },
    { id: 'sp2', name: 'Unity Cafe', city: 'London', type: 'Cafe', rating: 4.5, distance: '1.1 km', emoji: '&#9749;', color: '#92400e' },
    { id: 'sp3', name: 'Prism Bookstore', city: 'London', type: 'Bookstore', rating: 4.9, distance: '3.5 km', emoji: '&#128218;', color: '#1e40af' },
    { id: 'sp4', name: 'Rainbow Health Center', city: 'London', type: 'Health', rating: 4.7, distance: '4.2 km', emoji: '&#127752;', color: '#065f46' },
    { id: 'sp5', name: 'Safe Haven Lounge', city: 'Paris', type: 'Lounge', rating: 4.6, distance: '0.8 km', emoji: '&#127775;', color: '#7c2d12' },
    { id: 'sp6', name: 'Pride Arts Gallery', city: 'Berlin', type: 'Gallery', rating: 4.4, distance: '5.0 km', emoji: '&#127912;', color: '#4a1d96' },
];

const EVENTS = [
    {
        id: 'ev1', title: 'BLK PRIDE Gala - Paris',
        date: '2026-07-15', dateDisplay: { month: 'July', day: '15' },
        location: 'Paris, France', emoji: '&#127881;',
        desc: 'An evening celebrating Black LGBTQ+ excellence with performances, art exhibitions, and community networking. Join us for a night of pride, culture, and connection.',
        color: '#6b21a8',
    },
    {
        id: 'ev2', title: 'Afro-Queer Film Festival - NYC',
        date: '2026-08-02', dateDisplay: { month: 'Aug', day: '2-5', range: 'Aug 2-5' },
        location: 'New York City, USA', emoji: '&#127909;',
        desc: 'Four days of groundbreaking cinema showcasing stories from the Afro-Queer diaspora. Screenings, Q&As with directors, and panel discussions on representation in media.',
        color: '#92400e',
    },
    {
        id: 'ev3', title: 'Soul Brunch & Connect - Berlin',
        date: '2026-09-01', dateDisplay: { month: 'Sept', day: '1' },
        location: 'Berlin, Germany', emoji: '&#127860;',
        desc: 'A relaxed Sunday brunch bringing together the community for food, conversation, and new friendships. Live music and spoken word performances.',
        color: '#065f46',
    },
    {
        id: 'ev4', title: 'Queer Arts Collective - London',
        date: '2026-10-12', dateDisplay: { month: 'Oct', day: '12' },
        location: 'London, UK', emoji: '&#127912;',
        desc: 'A full day workshop and exhibition featuring queer artists of color. Painting, sculpture, digital art, and interactive installations.',
        color: '#1e40af',
    },
];

const JOURNEYS = [
    {
        id: 'j1', title: 'Accra: Queer Heritage Tour',
        desc: 'Accra Queer Heritage Tour - and sociocultural exploration of elements and break-traditions.',
        fullDesc: 'Explore the vibrant culture and history of Accra through a queer lens. Visit historic sites, meet local LGBTQ+ activists, enjoy traditional cuisine, and discover the rich heritage of Ghana\'s capital city. This 5-day journey includes guided tours, community meetups, and cultural experiences.',
        emoji: '&#127758;', duration: '5 days', color: '#92400e',
    },
    {
        id: 'j2', title: 'Salvador de Bahia: Afro-Brazilian',
        desc: 'Salvador de Bahia: afro curated entertainment, culture, music and afro-transition experiences.',
        fullDesc: 'Immerse yourself in the Afro-Brazilian culture of Salvador de Bahia. Experience Candombl\u00e9 ceremonies, capoeira workshops, traditional music, and the vibrant LGBTQ+ nightlife. A 7-day journey through art, spirituality, and community.',
        emoji: '&#127754;', duration: '7 days', color: '#6b21a8',
    },
    {
        id: 'j3', title: 'Black Queer Cape Town',
        desc: 'Black Queer Cape Town is a ground-breaking journey with Brazilian magic, and both splendor.',
        fullDesc: 'Discover Cape Town through the eyes of its Black queer community. From Table Mountain to the vibrant neighborhoods of Woodstock and Observatory, experience local culture, visit LGBTQ+ spaces, and connect with activists working for change.',
        emoji: '&#127757;', duration: '6 days', color: '#065f46',
    },
    {
        id: 'j4', title: 'Tokyo Rainbow Connection',
        desc: 'Explore Tokyo\'s thriving LGBTQ+ scene, from Shinjuku Ni-chome to cultural landmarks.',
        fullDesc: 'A unique 5-day journey through Tokyo\'s LGBTQ+ culture. Visit the famous Ni-chome district, attend drag shows, explore temples and shrines, and experience the intersection of traditional Japanese culture with modern queer identity.',
        emoji: '&#127884;', duration: '5 days', color: '#7c2d12',
    },
];

const CONNECTIONS = [
    { id: 'c1', name: 'Berry Chamcerer', emoji: '&#128104;', info: 'Basic Info' },
    { id: 'c2', name: 'Manthe Nais', emoji: '&#128105;', info: 'Basic Info' },
    { id: 'c3', name: 'Drohe Settines', emoji: '&#128104;', info: 'Basic Info' },
    { id: 'c4', name: 'Harry M.', emoji: '&#128105;', info: 'Basic Info' },
    { id: 'c5', name: 'Kali James', emoji: '&#128104;', info: 'Basic Info' },
];

const GROUPS = [
    { id: 'g1', name: 'LGBTQ+ Black Professionals', emoji: '&#128188;', color: '#4a1d96' },
    { id: 'g2', name: 'Queer Travel Buddies', emoji: '&#9992;', color: '#92400e' },
    { id: 'g3', name: 'Black Trans Joy', emoji: '&#10024;', color: '#065f46' },
    { id: 'g4', name: 'Pride Book Club', emoji: '&#128218;', color: '#1e40af' },
];

const POSTS = [
    {
        id: 'p1', userId: 'c1', userName: 'Janna Name', emoji: '&#128104;',
        time: '2 minutes ago',
        body: 'I don\'t save strength and transience! I laid the best lives into the rolling innovys ends comments...',
        likes: 12, comments: 3, shares: 1,
    },
    {
        id: 'p2', userId: 'c2', userName: 'Jauna Name', emoji: '&#128105;',
        time: '7 minutes ago',
        body: 'What lily LGBTQ 5m and bringing you first! The community here is absolutely amazing and I\'m so grateful for every connection made through this platform.',
        likes: 24, comments: 8, shares: 5,
    },
    {
        id: 'p3', userId: 'c3', userName: 'Alex Rivers', emoji: '&#128104;',
        time: '15 minutes ago',
        body: 'Just came back from the most incredible trip to Cape Town. The queer community there is vibrant and welcoming. Highly recommend the Woodstock neighborhood!',
        likes: 45, comments: 12, shares: 8,
    },
];

/* ===== PERSISTENCE ===== */
function save() {
    localStorage.setItem('aura_state', JSON.stringify({
        currentUser: STATE.currentUser,
        users: STATE.users,
        likedPosts: STATE.likedPosts,
    }));
}

function load() {
    const raw = localStorage.getItem('aura_state');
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

    if (tab === 'guide') renderGuide();
    if (tab === 'events') renderEvents();
    if (tab === 'travel') renderJourneys();
    if (tab === 'connect') renderConnect();
    if (tab === 'profile') renderProfile();
}

/* ===== AUTH ===== */
function handleRegister(e) {
    e.preventDefault();
    const name = document.getElementById('reg-name').value.trim();
    const email = document.getElementById('reg-email').value.trim();
    const password = document.getElementById('reg-password').value;
    const city = document.getElementById('reg-city').value.trim();

    if (STATE.users.find(u => u.email === email)) {
        showToast('Email already in use');
        return;
    }

    const user = {
        id: 'me_' + Date.now(),
        name, email, password, city,
        bio: 'Your Black LGBTQ+ community. It has the whole community. Remember to monitor up but the best circle, favorite actions have your art, knowledge and ours and it and something now the.',
        emoji: '&#128100;',
    };
    STATE.users.push(user);
    STATE.currentUser = user;
    save();
    enterApp();
}

function handleLogin(e) {
    e.preventDefault();
    const email = document.getElementById('login-email').value.trim();
    const password = document.getElementById('login-password').value;
    const user = STATE.users.find(u => u.email === email && u.password === password);
    if (!user) { showToast('Incorrect email or password'); return; }
    STATE.currentUser = user;
    save();
    enterApp();
}

function handleLogout() {
    STATE.currentUser = null;
    save();
    showPage('page-landing');
}

/* ===== ENTER APP ===== */
function enterApp() {
    showPage('page-app');
    switchTab('guide');
}

/* ===== THE GUIDE ===== */
function renderGuide() {
    const scroll = document.getElementById('places-scroll');
    scroll.innerHTML = '';

    SAFE_SPACES.forEach(place => {
        const card = document.createElement('div');
        card.className = 'place-card';
        card.innerHTML = `
            <div class="place-card-image" style="background: linear-gradient(135deg, ${place.color}, #1a1118)">${place.emoji}</div>
            <div class="place-card-info">
                <div class="place-card-name">${escapeHtml(place.name)}</div>
                <div class="place-card-rating">${'&#9733;'.repeat(Math.floor(place.rating))} ${place.rating}</div>
                <div class="place-card-distance">${place.distance}</div>
            </div>
        `;
        card.onclick = () => showToast(place.name + ' - ' + place.city);
        scroll.appendChild(card);
    });
}

/* ===== EVENTS ===== */
function renderEvents() {
    const list = document.getElementById('events-list');
    list.innerHTML = '';

    EVENTS.forEach(ev => {
        const card = document.createElement('div');
        card.className = 'event-card';
        card.innerHTML = `
            <div class="event-date-badge">
                <div class="event-date-month">${ev.dateDisplay.month}</div>
                <div class="event-date-day">${ev.dateDisplay.day}</div>
                ${ev.dateDisplay.range ? `<div class="event-date-range">${ev.dateDisplay.range}</div>` : ''}
            </div>
            <div class="event-card-content">
                <div class="event-card-image" style="background: linear-gradient(135deg, ${ev.color}, #1a1118)">${ev.emoji}</div>
                <div class="event-card-info">
                    <div class="event-card-title">${escapeHtml(ev.title)}</div>
                    <div class="event-card-location">&#128205; ${escapeHtml(ev.location)}</div>
                    <button class="btn-view-details" onclick="openEventModal('${ev.id}')">View Details</button>
                </div>
            </div>
        `;
        list.appendChild(card);
    });
}

function openEventModal(eventId) {
    const ev = EVENTS.find(e => e.id === eventId);
    if (!ev) return;
    const body = document.getElementById('event-modal-body');
    body.innerHTML = `
        <div class="modal-detail-image" style="background: linear-gradient(135deg, ${ev.color}, #1a1118)">${ev.emoji}</div>
        <div class="modal-detail-body">
            <h2>${escapeHtml(ev.title)}</h2>
            <div class="detail-meta">&#128205; ${escapeHtml(ev.location)} &middot; ${ev.dateDisplay.month} ${ev.dateDisplay.day}</div>
            <div class="detail-desc">${escapeHtml(ev.desc)}</div>
            <button class="btn btn-primary btn-full">RSVP to Event</button>
        </div>
    `;
    document.getElementById('event-modal').style.display = 'flex';
}

function closeEventModal() {
    document.getElementById('event-modal').style.display = 'none';
}

/* ===== TRAVEL / JOURNEYS ===== */
function renderJourneys() {
    const list = document.getElementById('journeys-list');
    list.innerHTML = '';

    JOURNEYS.forEach(j => {
        const card = document.createElement('div');
        card.className = 'journey-card';
        card.innerHTML = `
            <div class="journey-card-image" style="background: linear-gradient(135deg, ${j.color}, #1a1118)">${j.emoji}</div>
            <div class="journey-card-info">
                <div class="journey-card-title">${escapeHtml(j.title)}</div>
                <div class="journey-card-desc">${escapeHtml(j.desc)}</div>
                <div class="journey-card-footer">
                    <button class="btn-explore" onclick="openJourneyModal('${j.id}')">Explore</button>
                </div>
            </div>
        `;
        list.appendChild(card);
    });
}

function openJourneyModal(journeyId) {
    const j = JOURNEYS.find(jr => jr.id === journeyId);
    if (!j) return;
    const body = document.getElementById('journey-modal-body');
    body.innerHTML = `
        <div class="modal-detail-image" style="background: linear-gradient(135deg, ${j.color}, #1a1118)">${j.emoji}</div>
        <div class="modal-detail-body">
            <h2>${escapeHtml(j.title)}</h2>
            <div class="detail-meta">&#9992; ${j.duration} journey</div>
            <div class="detail-desc">${escapeHtml(j.fullDesc)}</div>
            <button class="btn btn-primary btn-full">Book This Journey</button>
        </div>
    `;
    document.getElementById('journey-modal').style.display = 'flex';
}

function closeJourneyModal() {
    document.getElementById('journey-modal').style.display = 'none';
}

/* ===== CONNECT ===== */
function renderConnect() {
    renderConnections();
    renderGroups();
    renderFeed();
}

function renderConnections() {
    const scroll = document.getElementById('connections-scroll');
    scroll.innerHTML = '';

    CONNECTIONS.forEach(c => {
        const bubble = document.createElement('div');
        bubble.className = 'connection-bubble';
        bubble.innerHTML = `
            <div class="connection-avatar">${c.emoji}</div>
            <div class="connection-name">${escapeHtml(c.name)}</div>
            <div class="connection-info">${c.info}</div>
        `;
        bubble.onclick = () => showToast('Profile: ' + c.name);
        scroll.appendChild(bubble);
    });
}

function renderGroups() {
    const scroll = document.getElementById('groups-scroll');
    scroll.innerHTML = '';

    GROUPS.forEach(g => {
        const card = document.createElement('div');
        card.className = 'group-card';
        card.innerHTML = `
            <div class="group-card-image" style="background: linear-gradient(135deg, ${g.color}, #1a1118)">${g.emoji}</div>
            <div class="group-card-name">${escapeHtml(g.name)}</div>
        `;
        card.onclick = () => showToast('Group: ' + g.name);
        scroll.appendChild(card);
    });
}

function renderFeed() {
    const feed = document.getElementById('social-feed');
    feed.innerHTML = '';

    POSTS.forEach(post => {
        const isLiked = STATE.likedPosts.includes(post.id);
        const card = document.createElement('div');
        card.className = 'post-card';
        card.innerHTML = `
            <div class="post-header">
                <div class="post-avatar">${post.emoji}</div>
                <div class="post-user-info">
                    <div class="post-username">${escapeHtml(post.userName)}</div>
                    <div class="post-time">${post.time}</div>
                </div>
            </div>
            <div class="post-body">
                ${escapeHtml(post.body.substring(0, 120))}${post.body.length > 120 ? '... <span class="read-more">More</span>' : ''}
            </div>
            <div class="post-actions">
                <button class="post-action ${isLiked ? 'liked' : ''}" onclick="toggleLike('${post.id}', this)">
                    <span class="post-action-icon">${isLiked ? '&#10084;' : '&#9825;'}</span> Like
                </button>
                <button class="post-action">
                    <span class="post-action-icon">&#128172;</span> Comment
                </button>
                <button class="post-action">
                    <span class="post-action-icon">&#128257;</span> Share
                </button>
            </div>
        `;
        feed.appendChild(card);
    });
}

function toggleLike(postId, btn) {
    const idx = STATE.likedPosts.indexOf(postId);
    if (idx === -1) {
        STATE.likedPosts.push(postId);
    } else {
        STATE.likedPosts.splice(idx, 1);
    }
    save();
    renderFeed();
}

/* ===== PROFILE ===== */
function renderProfile() {
    const container = document.getElementById('profile-content');
    const user = STATE.currentUser;
    if (!user) return;

    container.innerHTML = `
        <div class="profile-header-section">
            <div class="profile-avatar-large">${user.emoji}</div>
            <div class="profile-user-details">
                <div class="profile-display-name">${escapeHtml(user.name)}</div>
                <div class="profile-bio-text">
                    ${escapeHtml(user.bio || 'Your community bio...')}
                    <span class="read-more">Read More</span>
                </div>
            </div>
        </div>

        <div class="profile-section">
            <h3>My Saved Places/Events/Journeys</h3>
            <div class="profile-saved-grid">
                ${SAFE_SPACES.slice(0, 3).map(sp => `
                    <div class="saved-item">
                        <div class="saved-item-image" style="background: linear-gradient(135deg, ${sp.color}, #1a1118)">${sp.emoji}</div>
                        <div class="saved-item-name">${escapeHtml(sp.name)}</div>
                    </div>
                `).join('')}
                ${JOURNEYS.slice(0, 2).map(j => `
                    <div class="saved-item">
                        <div class="saved-item-image" style="background: linear-gradient(135deg, ${j.color}, #1a1118)">${j.emoji}</div>
                        <div class="saved-item-name">${escapeHtml(j.title)}</div>
                    </div>
                `).join('')}
            </div>
        </div>

        <div class="profile-menu-list">
            <button class="profile-menu-item" onclick="showToast('Safety Settings')">
                <div class="profile-menu-item-left">
                    <span class="profile-menu-icon">&#128274;</span>
                    <span class="profile-menu-label">Safety Settings</span>
                </div>
                <span class="profile-menu-arrow">&#8250;</span>
            </button>
            <button class="profile-menu-item" onclick="showToast('Notifications')">
                <div class="profile-menu-item-left">
                    <span class="profile-menu-icon">&#128276;</span>
                    <span class="profile-menu-label">Notifications</span>
                </div>
                <span class="profile-menu-arrow">&#8250;</span>
            </button>
            <button class="profile-menu-item" onclick="showToast('Privacy')">
                <div class="profile-menu-item-left">
                    <span class="profile-menu-icon">&#128065;</span>
                    <span class="profile-menu-label">Privacy</span>
                </div>
                <span class="profile-menu-arrow">&#8250;</span>
            </button>
            <button class="profile-menu-item" onclick="showToast('Account')">
                <div class="profile-menu-item-left">
                    <span class="profile-menu-icon">&#9881;</span>
                    <span class="profile-menu-label">Account Settings</span>
                </div>
                <span class="profile-menu-arrow">&#8250;</span>
            </button>
            <button class="profile-menu-item" onclick="showToast('Help')">
                <div class="profile-menu-item-left">
                    <span class="profile-menu-icon">&#10068;</span>
                    <span class="profile-menu-label">Help & Support</span>
                </div>
                <span class="profile-menu-arrow">&#8250;</span>
            </button>
        </div>

        <button class="btn-feedback" onclick="showToast('Feedback & Reporting')">Feedback & Reporting</button>
        <button class="btn-logout" onclick="handleLogout()">Sign Out</button>
    `;
}

/* ===== SEARCH ===== */
function openSearchModal() {
    document.getElementById('search-modal').style.display = 'flex';
    document.getElementById('search-input').value = '';
    document.getElementById('search-results').innerHTML = '';
    setTimeout(() => document.getElementById('search-input').focus(), 100);
}

function closeSearchModal() {
    document.getElementById('search-modal').style.display = 'none';
}

function handleSearch(query) {
    const results = document.getElementById('search-results');
    if (!query.trim()) { results.innerHTML = ''; return; }

    const q = query.toLowerCase();
    const matched = [];

    SAFE_SPACES.forEach(sp => {
        if (sp.name.toLowerCase().includes(q) || sp.city.toLowerCase().includes(q) || sp.type.toLowerCase().includes(q)) {
            matched.push({ name: sp.name, subtitle: sp.city + ' - ' + sp.type, emoji: sp.emoji });
        }
    });

    EVENTS.forEach(ev => {
        if (ev.title.toLowerCase().includes(q) || ev.location.toLowerCase().includes(q)) {
            matched.push({ name: ev.title, subtitle: ev.location, emoji: ev.emoji });
        }
    });

    JOURNEYS.forEach(j => {
        if (j.title.toLowerCase().includes(q)) {
            matched.push({ name: j.title, subtitle: j.duration + ' journey', emoji: j.emoji });
        }
    });

    if (matched.length === 0) {
        results.innerHTML = '<p style="text-align:center;color:var(--text-muted);padding:20px">No results found</p>';
        return;
    }

    results.innerHTML = matched.map(item => `
        <div class="search-result-item" onclick="closeSearchModal(); showToast('${escapeHtml(item.name)}')">
            <div class="search-result-icon">${item.emoji}</div>
            <div class="search-result-info">
                <h4>${escapeHtml(item.name)}</h4>
                <p>${escapeHtml(item.subtitle)}</p>
            </div>
        </div>
    `).join('');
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
