-- =============================================
-- Portfolio CMS - Supabase Schema
-- Run this in Supabase SQL Editor
-- =============================================

-- Home Page
CREATE TABLE IF NOT EXISTS home (
    id SERIAL PRIMARY KEY,
    greeting TEXT DEFAULT 'Hello, I''m',
    name TEXT DEFAULT 'Your Name',
    title TEXT DEFAULT 'Full Stack Developer',
    subtitle TEXT DEFAULT 'I build things for the web',
    collab_text TEXT DEFAULT 'Open to collaborations & new opportunities',
    cta_text TEXT DEFAULT 'View My Work',
    cta_link TEXT DEFAULT '#projects',
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- About Page
CREATE TABLE IF NOT EXISTS about (
    id SERIAL PRIMARY KEY,
    image_url TEXT DEFAULT '',
    image_shape TEXT DEFAULT 'circle',  -- circle | square | rectangle | hexagon
    bio_title TEXT DEFAULT 'About Me',
    bio TEXT DEFAULT 'Write something about yourself here...',
    resume_link TEXT DEFAULT '',
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Skills
CREATE TABLE IF NOT EXISTS skills (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    image_url TEXT DEFAULT '',
    description TEXT DEFAULT '',
    certification_name TEXT DEFAULT '',
    certification_url TEXT DEFAULT '',
    category TEXT DEFAULT 'General',
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Projects
CREATE TABLE IF NOT EXISTS projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    image_url TEXT DEFAULT '',
    description TEXT DEFAULT '',
    tech_stack TEXT DEFAULT '',   -- comma-separated
    live_url TEXT DEFAULT '',
    github_url TEXT DEFAULT '',
    video_url TEXT DEFAULT '',
    featured BOOLEAN DEFAULT FALSE,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Contact
CREATE TABLE IF NOT EXISTS contact (
    id SERIAL PRIMARY KEY,
    email TEXT DEFAULT '',
    phone TEXT DEFAULT '',
    location TEXT DEFAULT '',
    github_url TEXT DEFAULT '',
    linkedin_url TEXT DEFAULT '',
    twitter_url TEXT DEFAULT '',
    instagram_url TEXT DEFAULT '',
    website_url TEXT DEFAULT '',
    contact_heading TEXT DEFAULT 'Get In Touch',
    contact_subtext TEXT DEFAULT 'Feel free to reach out!',
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Chat Knowledge Base
CREATE TABLE IF NOT EXISTS chat_knowledge (
    id SERIAL PRIMARY KEY,
    category TEXT DEFAULT 'general',
    question TEXT NOT NULL,
    answer TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Insert default rows (one per singleton table)
INSERT INTO home (id) VALUES (1) ON CONFLICT (id) DO NOTHING;
INSERT INTO about (id) VALUES (1) ON CONFLICT (id) DO NOTHING;
INSERT INTO contact (id) VALUES (1) ON CONFLICT (id) DO NOTHING;
