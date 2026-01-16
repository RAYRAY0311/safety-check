-- Safety Check 打卡系统数据表
-- 在 Supabase SQL Editor 中执行此脚本

-- 创建打卡记录表
CREATE TABLE IF NOT EXISTS checkins (
    id BIGSERIAL PRIMARY KEY,
    person_name VARCHAR(100) NOT NULL,
    checkin_time TIMESTAMP WITH TIME ZONE NOT NULL,
    status VARCHAR(50) DEFAULT 'confirmed',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 为常用查询创建索引
CREATE INDEX IF NOT EXISTS idx_checkins_time ON checkins(checkin_time DESC);
CREATE INDEX IF NOT EXISTS idx_checkins_person ON checkins(person_name);

-- 启用行级安全性 (RLS)
ALTER TABLE checkins ENABLE ROW LEVEL SECURITY;

-- 允许所有人插入数据（打卡）
CREATE POLICY "Allow insert for all users"
    ON checkins
    FOR INSERT
    TO anon
    WITH CHECK (true);

-- 允许所有人读取数据（查看打卡记录）
CREATE POLICY "Allow read for all users"
    ON checkins
    FOR SELECT
    TO anon
    USING (true);

-- 可选：添加注释
COMMENT ON TABLE checkins IS 'Safety Check 打卡记录表';
COMMENT ON COLUMN checkins.person_name IS '打卡人姓名';
COMMENT ON COLUMN checkins.checkin_time IS '打卡时间';
COMMENT ON COLUMN checkins.status IS '打卡状态';
