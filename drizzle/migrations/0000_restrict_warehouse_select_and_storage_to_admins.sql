-- Replace overly permissive USING (true) SELECT policies on warehouse tables with admin-only policies
DROP POLICY IF EXISTS "Anyone can view shelves" ON public.shelves;
CREATE POLICY "Admins can view shelves"
  ON public.shelves
  FOR SELECT
  TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin'::app_role)));

DROP POLICY IF EXISTS "Anyone can view sectors" ON public.sectors;
CREATE POLICY "Admins can view sectors"
  ON public.sectors
  FOR SELECT
  TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin'::app_role)));

DROP POLICY IF EXISTS "Anyone can view placements" ON public.product_placements;
CREATE POLICY "Admins can view placements"
  ON public.product_placements
  FOR SELECT
  TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin'::app_role)));

DROP POLICY IF EXISTS "Anyone can view products" ON public.products;
CREATE POLICY "Admins can view products"
  ON public.products
  FOR SELECT
  TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin'::app_role)));

DROP POLICY IF EXISTS "Anyone can view operations" ON public.operations;
CREATE POLICY "Admins can view operations"
  ON public.operations
  FOR SELECT
  TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin'::app_role)));

REVOKE ALL ON public.shelves, public.sectors, public.product_placements, public.products, public.operations FROM anon;

-- Restrict SELECT on product-images storage objects to authenticated admins
DROP POLICY IF EXISTS "Authenticated can view product images" ON storage.objects;
CREATE POLICY "Admins can view product images"
  ON storage.objects
  FOR SELECT
  TO authenticated
  USING (bucket_id = 'product-images' AND (select public.has_role((select auth.uid()), 'admin'::app_role)));