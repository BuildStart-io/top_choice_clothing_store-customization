-- Ensure auth.users creates profiles, roles, and settings in top_clothes schema
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
DROP TRIGGER IF EXISTS on_auth_user_created_role ON auth.users;
DROP TRIGGER IF EXISTS on_auth_user_created_settings ON auth.users;

CREATE TRIGGER on_auth_user_created 
  AFTER INSERT ON auth.users 
  FOR EACH ROW EXECUTE FUNCTION top_clothes.handle_new_user();

CREATE TRIGGER on_auth_user_created_role 
  AFTER INSERT ON auth.users 
  FOR EACH ROW EXECUTE FUNCTION top_clothes.handle_new_user_role();

CREATE TRIGGER on_auth_user_created_settings 
  AFTER INSERT ON auth.users 
  FOR EACH ROW EXECUTE FUNCTION top_clothes.handle_new_user_settings();
