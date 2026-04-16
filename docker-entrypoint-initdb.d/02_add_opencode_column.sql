-- =============================================================
-- Add default_model_opencode column for OpenCode AI provider
-- =============================================================
ALTER TABLE ai_workspace_settings ADD COLUMN IF NOT EXISTS default_model_opencode VARCHAR;
