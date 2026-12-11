#!/usr/bin/env bash
set -euo pipefail

# Re-apply the {C}odeswot branding that Omarchy updates reset in root-owned
# files: /etc/os-release, the limine bootloader header, and the Plymouth boot
# screen. Run as your user (it calls sudo itself). Safe to re-run.

if (( EUID == 0 )); then
  echo "Run as your user, not under sudo." >&2
  exit 1
fi

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
stamp=$(date +%s)

# os-release: only the branding fields, so VERSION_ID/BUILD_ID stay current.
if ! grep -q '^PRETTY_NAME="{C}odeswot"' /etc/os-release; then
  echo "==> Restoring /etc/os-release branding"
  sudo cp /etc/os-release "/etc/os-release.bak.$stamp"
  sudo sed -i \
    -e 's/^PRETTY_NAME=.*/PRETTY_NAME="{C}odeswot"/' \
    -e 's/^ANSI_COLOR=.*/ANSI_COLOR="38;2;80;148;117"/' \
    /etc/os-release
fi

# limine: swap in the repo's header (everything before the first entry) and
# rename the OS entry, keeping the live auto-generated kernel entries.
limine=/boot/limine.conf
if ! sudo grep -q '^interface_branding: {C}odeswot' "$limine"; then
  echo "==> Restoring limine bootloader branding"
  tmp=$(mktemp)
  sed -n '/^\//q;p' "$DOTFILES_DIR/system/limine.conf" > "$tmp"
  sudo sed -n '/^\//,$p' "$limine" |
    sed -e 's|^/Omarchy$|/{C}odeswot|' -e 's|^comment: Omarchy$|comment: {C}odeswot|' >> "$tmp"
  sudo cp "$limine" "$limine.bak.$stamp"
  sudo diff "$limine" "$tmp" || true
  sudo install -m 600 "$tmp" "$limine"
  rm -f "$tmp"
fi

# Plymouth boot / disk-unlock screen.
case $(omarchy-plymouth-current) in
  codeswot | "{c}odeswot") ;;
  *)
    echo "==> Restoring codeswot boot screen"
    omarchy plymouth set by theme codeswot
    ;;
esac

echo "==> System branding restored."
