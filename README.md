# Multiverse Study Arena — CBSE Class 12 AI Exam Prep

A super-cool, multi-theme gamified study app powered by **Groq Llama AI** (NO Claude!) and **345 real questions** extracted straight from your 10 uploaded CBSE Class 12 Chemistry & Mathematics question papers.

## Features Included
- **Student Login, Details & OTP Verification** — Name, Grade, Board, School, Roll No., Email, Password, and 6-digit verification code gate (local demo OTP shown on screen so you can test instantly without SMTP setup).
- **Pre-Loaded Uploaded Question Papers (345 Real Questions)** — Directly extracted from your uploaded PDFs:
  - **Chemistry (6 Papers, 198 Qs):** `56/1/1`, `56/1/2`, `56/1/3`, `56/2/1`, `56/2/2`, `56/2/3`
  - **Mathematics (4 Papers, 147 Qs):** `65/7/1`, `65/7/2`, `65/7/3`, `65(B)/7`
  - **Bonus:** All 10 original PDFs are bundled in `backend/papers/` so students can open any original PDF right from a question card, AND upload **new PDF papers** anytime!
- **AI Concept Summary & Read-Aloud** — Generates a focused concept briefing for the selected paper/chapter/type (powered by Groq Llama 3.3 70B when your API key is added, with a smart CBSE digest fallback). Includes **Voice Read-Aloud (TTS)**.
- **One-by-One Practice & Evaluation**:
  - **MCQs & Assertion-Reason (1M):** Click options A/B/C/D → submit → instant grade (`S`, `A+`, `A`, `B`, `C`, `D`), explanation, XP, and themed movie character appreciation!
  - **2M / 3M / 4M Case Study / 5M Long Answers:** **Type OR Speak** your answer using live Speech-to-Text (`Web Speech API` in Chrome/Edge) → evaluated against CBSE marking guidelines!
  - **Ask Mentor Mini Chat:** Ask follow-up doubts right inside any question card.
- **3 Switchable Movie & Game Themes**:
  - **Stark Arena** (Avengers-inspired obsidian/cyan/crimson HUD + animated holographic core mentor + hero movie quotes)
  - **Vice City** (GTA-6-inspired sunset coral/amber/aqua neon coastal theme + strategist avatar + mission-passed quotes)
  - **Starlight Kingdom** (Disney-inspired sapphire & starlight gold theme + owl scholar avatar + classic animated movie quotes)
- **Extra Features Added**:
  - **Student Community Hub** (post doubts/tips/notes, upvote, reply, filter by subject, earn XP)
  - **Live Scoreboard / Leaderboard** (Top-3 podium + full rankings)
  - **Timed Mock Exam Mode** (countdown timer, question palette, auto-graded report card)
  - **Chapter Mastery Radar** (tracks weak vs strong chapters automatically)
  - **3D Flip Revision Flashcards** for high-yield CBSE Class 12 Chemistry & Maths facts
  - **XP, Streaks, Rank Titles & Badges** themed per universe

---

## Quick Setup (5 Minutes on Windows / Mac / Linux)

### Step 1: Prerequisites
Install:
- **Python 3.10+** — https://www.python.org/downloads/
- **Node.js 18+** (only needed if you edit/rebuild the frontend) — https://nodejs.org/

### Step 2: Get Your FREE Groq API Key (NO Claude!)
1. Go to **https://console.groq.com/keys** and sign in (free tier available).
2. Click **Create API Key** and copy your key (`gsk_...`).
3. Inside `backend/`, copy `.env.example` to `.env`:
   - **Mac/Linux:** `cp backend/.env.example backend/.env`
   - **Windows:** `copy backend\.env.example backend\.env`
4. Paste your key into `backend/.env`:
   ```env
   GROQ_API_KEY=gsk_your_actual_key_here
   GROQ_MODEL=llama-3.3-70b-versatile
   PORT=8000
   ```
   *(Other fast Groq models you can switch to: `llama-3.1-8b-instant`, `mixtral-8x7b-32768`, `gemma2-9b-it`.)*

> **Works even without a key!** Out of the box, 85+ MCQs/A-R have verified CBSE answer keys and subjective questions use a built-in smart keyword rubric so you can demo immediately while setting up your Groq key.

### Step 3: Run the App!

#### Option A — One-Command Launch (Easiest)
- **Windows:** Double-click `start.bat`
- **Mac / Linux:**
  ```bash
  chmod +x start.sh
  ./start.sh
  ```
Open **http://localhost:8000** in **Chrome or Edge** (best support for Voice Answer microphone!).

#### Option B — Manual Dev Mode (Frontend + Backend separately)
```bash
# Terminal 1 — Backend (FastAPI)
cd backend
python3 -m pip install -r requirements.txt
python3 -m uvicorn main:app --reload --port 8000

# Terminal 2 — Frontend (React + Vite)
cd frontend
npm install
npm run dev
```
Open **http://localhost:5173**!

### Demo Student Account
Click **“Instant Demo (Aarav • Class 12 CBSE)”** on the login page, OR register a brand new student account (the local 6-digit verification OTP is displayed on-screen for easy testing).

---

## Re-extracting or Adding More Question Papers
- **From the UI:** Go to **Papers Vault → Add a New Question Paper PDF**, upload any CBSE PDF, and it automatically extracts and indexes the questions into SQLite!
- **From CLI:** Drop PDFs into `backend/papers/` and run:
  ```bash
  python3 backend/pdf_extractor.py
  python3 backend/enrich_answers.py
  ```

---

## Suggested 8-Hour Build / Demo Schedule
| Hour | Milestone |
|---|---|
| Hour 1 | Install Python/Node, extract zip, paste Groq API key in `backend/.env`, launch `start.bat` / `start.sh` |
| Hour 2 | Test Signup + Student Verification + switch between Avengers / Vice City / Disney themes |
| Hour 3 | Verify real uploaded Chemistry (`56/1/1`, `56/2/1`) & Maths (`65/7/1`) questions + AI Summary |
| Hour 4 | Test MCQ evaluation + Voice-to-Text (`Speak Answer`) on 2M/3M questions |
| Hour 5 | Add more custom PDFs or school papers via Papers Vault & verify extraction |
| Hour 6 | Customize quotes, school name, or extra flashcards in `frontend/src/data/themes.js` |
| Hour 7 | Test Mock Exam Mode, Community doubts/replies, and Live Scoreboard rankings |
| Hour 8 | Rehearse demo flow & optionally deploy (Render / Railway for backend + Vercel for frontend) |

## Project Structure
```text
multiverse-study-arena/
├── backend/
│   ├── main.py              # FastAPI REST API + SPA static server
│   ├── db.py                # SQLite schema & seeding (users, papers, questions, community, leaderboard)
│   ├── groq_service.py      # Groq Llama API tutor, MCQ/subjective evaluator & themed movie dialogues
│   ├── pdf_extractor.py     # CBSE PDF question extractor & syllabus chapter classifier
│   ├── enrich_answers.py    # Verified CBSE MCQ answer keys & explanations
│   ├── question_bank.json   # All 345 extracted real questions from your 10 uploaded PDFs
│   ├── papers/              # Original 10 uploaded CBSE Class 12 PDFs
│   ├── requirements.txt
│   └── .env.example
├── frontend/
│   ├── public/assets/       # High-res generated theme hero banners & mentor avatars
│   ├── src/
│   │   ├── data/themes.js   # Avengers, Vice City, Disney themes + ranks + flashcards
│   │   ├── components/      # AuthView, Sidebar, HomeView, StudyArena, MockExam, Community, Leaderboard, PapersVault, Flashcards
│   │   ├── services/api.js
│   │   ├── App.jsx
│   │   └── index.css        # Custom Vanilla CSS multi-theme design system
│   ├── index.html
│   ├── package.json
│   └── vite.config.js
├── start.sh                 # Mac/Linux one-command launcher
├── start.bat                # Windows one-command launcher
└── README.md
```

*Note: All movie/game theme visuals, emblems, and dialogues are original stylized fan-inspired tributes created for educational motivation.*
