-- With a display name set, the portal hides the account's GitHub avatar, since the image URL
-- carries its GitHub ID and the picture often identifies the person. An account that only wants
-- a different name can opt back in to showing its picture.
ALTER TABLE users ADD COLUMN show_github_avatar INTEGER NOT NULL DEFAULT 0
  CHECK (show_github_avatar IN (0, 1));
