// frontend/js/api_helper.js
const API_BASE = 'http://takora.gt.tc/frontend/login.html';

function setUser(user) { localStorage.setItem('user', JSON.stringify(user)); }
function getUser() { return JSON.parse(localStorage.getItem('user')); }
function clearUser() { localStorage.removeItem('user'); }
function isLoggedIn() { return !!getUser(); }

function logout() {
    clearUser();
    window.location.href = 'login.html';
}

function requireAuth() {
    if (!isLoggedIn()) {
        window.location.href = 'login.html';
    }
}

async function callAPI(endpoint, method = 'GET', data = null) {
    const url = API_BASE + endpoint;
    const options = { method, headers: { 'Content-Type': 'application/json' } };
    if (data) options.body = JSON.stringify(data);
    const res = await fetch(url, options);
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    return await res.json();
}

// Mahasiswa
async function getTugas(userId) {
    return callAPI(`tugas.php?user_id=${userId}`);
}
async function getTugasDetail(id, userId) {
    return callAPI(`tugas_detail.php?id=${id}&user_id=${userId}`);
}
async function createTugas(data) {
    return callAPI('tugas_tambah.php', 'POST', data);
}
async function updateTugas(data) {
    return callAPI('tugas_edit.php', 'POST', data);
}
async function deleteTugas(id, userId) {
    return callAPI(`tugas_hapus.php?id=${id}&user_id=${userId}`, 'DELETE');
}
async function getMatkul() {
    return callAPI('matkul.php');
}
async function getNotifikasi(userId) {
    return callAPI(`notifikasi.php?user_id=${userId}`);
}
async function markNotifikasiRead(id_notif, userId) {
    return callAPI('notifikasi_baca.php', 'POST', { id_notif, user_id: userId });
}

// Dosen
async function getMatkulDosen(id_dosen) {
    return callAPI(`matkul_dosen.php?id_dosen=${id_dosen}`);
}
async function getMahasiswaPerMatkul(id_matkul) {
    return callAPI(`mahasiswa_per_matkul.php?id_matkul=${id_matkul}`);
}
async function getTugasPerMatkul(id_matkul) {
    return callAPI(`tugas_per_matkul.php?id_matkul=${id_matkul}`);
}

// Enrollment
async function getEnrollment(userId) {
    return callAPI(`enrollment.php?user_id=${userId}`);
}
async function addEnrollment(data) {
    return callAPI('enrollment_add.php', 'POST', data);
}
async function deleteEnrollment(id) {
    return callAPI(`enrollment_delete.php?id=${id}`, 'DELETE');
}