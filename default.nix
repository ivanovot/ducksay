{ lib, buildGoModule }:

buildGoModule {
  pname = "ducksay";
  version = "1.0.0";

  src = ./.;

  vendorHash = null; 
  
  meta = with lib; {
    description = "cowsay but ducksay";
    license = licenses.mit;
  };
}
