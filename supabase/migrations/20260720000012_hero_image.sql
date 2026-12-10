-- TreadFlow: static hero image option
--
-- Previously the storefront hero only supported a video background
-- (shops.hero_video_url). Shops can now instead choose a static image,
-- uploaded to the existing "shop-gallery" storage bucket (same bucket,
-- same RLS policies as the photo gallery — path convention
-- "<shop_id>/hero-<filename>" already satisfies the owner-write policy
-- since it starts with the shop's own id).
--
-- hero_media_type controls which of hero_video_url / hero_image_url the
-- storefront actually renders; default 'video' preserves every existing
-- shop's current behavior exactly.
--
-- Same rules as prior migrations: review and run yourself.

alter table public.shops
  add column if not exists hero_image_url text,
  add column if not exists hero_media_type text not null default 'video';
