#!/usr/bin/env bash
# Tests that every skill in plugins/ is wired up for Claude, Codex, Kiro and OpenCode.
#
# Run: bash tests/hosts.test.sh
set -u

root="$(cd "$(dirname "$0")/.." && pwd)"
failures=0
failed_here=0

fail() {
    echo "    $1"
    failed_here=1
}

skills() {
    find "$root/plugins" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | sort
}

readme_section() {
    awk -v head="**$1**" '$0 == head { on = 1; next } /^(\*\*|## )/ { on = 0 } on' "$root/README.md"
}

kiro_section() {
    readme_section Kiro
}

every_skill_linked() {
    for name in $(skills); do
        link="$root/.kiro/skills/$name"
        if [ ! -L "$link" ]; then
            fail "not a symlink: .kiro/skills/$name"
            continue
        fi
        [ "$(readlink "$link")" = "../../plugins/$name/skills/$name" ] || fail "wrong target: $name"
        [ -f "$link/SKILL.md" ] || fail "no SKILL.md through: $name"
    done
}

no_stray_links() {
    [ -d "$root/.kiro/skills" ] || { fail "no .kiro/skills"; return; }
    for link in "$root"/.kiro/skills/*; do
        [ -d "$root/plugins/$(basename "$link")" ] || fail "no such plugin: $(basename "$link")"
    done
}

readme_installs_every_skill() {
    section="$(kiro_section)"
    [ -n "$section" ] || { fail "README has no Kiro section"; return; }
    for name in $(skills); do
        line="ln -s ~/AI-Tools/plugins/$name/skills/$name ~/.kiro/skills/$name"
        case "$section" in
            *"$line"*) ;;
            *) fail "no install line: $name" ;;
        esac
    done
}

readme_adding_step() {
    for dir in .kiro/skills .opencode/skills; do
        awk '/^## Adding a new skill/ { on = 1 } on' "$root/README.md" | grep -qF "$dir" ||
            fail "Adding a new skill does not name $dir"
    done
}

readme_installs_opencode() {
    section="$(readme_section OpenCode)"
    [ -n "$section" ] || { fail "README has no OpenCode section"; return; }
    for name in $(skills); do
        line="ln -s ~/AI-Tools/plugins/$name/skills/$name ~/.config/opencode/skills/$name"
        case "$section" in
            *"$line"*) ;;
            *) fail "no OpenCode install line: $name" ;;
        esac
    done
}

skills_name_kiro_files() {
    grep -q 'AGENTS.md` for Codex and Kiro' "$root/plugins/plan/skills/plan/SKILL.md" ||
        fail "plan does not say Kiro uses AGENTS.md"
    grep -q '~/.kiro/steering/' "$root/plugins/ship/skills/ship/SKILL.md" ||
        fail "ship does not name ~/.kiro/steering/"
}

all_hosts_discover_same_skills() {
    for host in .claude .agents .kiro .opencode; do
        for name in $(skills); do
            link="$root/$host/skills/$name"
            [ -L "$link" ] && [ -f "$link/SKILL.md" ] || fail "missing or broken: $host/skills/$name"
        done
        for link in "$root/$host/skills/"*; do
            [ -f "$root/plugins/$(basename "$link")/skills/$(basename "$link")/SKILL.md" ] ||
                fail "stray skill: $link"
        done
    done
}

marketplace_packages_agree() {
    python3 - "$root" <<'PY' || fail "marketplace/package mismatch"
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
plugins = {p.name for p in (root / 'plugins').iterdir() if p.is_dir()}
claude = json.loads((root / '.claude-plugin/marketplace.json').read_text())
codex = json.loads((root / '.agents/plugins/marketplace.json').read_text())
for catalog in (claude, codex):
    names = [p['name'] for p in catalog['plugins']]
    assert len(names) == len(set(names)), 'duplicate marketplace entry'
    assert set(names) == plugins, 'marketplace omits or invents a plugin'
for entry in claude['plugins']:
    name = entry['name']
    package = root / 'plugins' / name
    cm = json.loads((package / '.claude-plugin/plugin.json').read_text())
    xm = json.loads((package / '.codex-plugin/plugin.json').read_text())
    for key in ('name', 'version', 'description'):
        assert entry[key] == cm[key] == xm[key], f'{name}: inconsistent {key}'
    assert (root / entry['source']).resolve() == package.resolve(), name
    source = next(p['source'] for p in codex['plugins'] if p['name'] == name)
    assert source['source'] == 'local', name
    assert (root / source['path']).resolve() == package.resolve(), name
    skills_dir = package / xm['skills']
    assert (skills_dir / name / 'SKILL.md').is_file(), f'{name}: missing payload'
    assert not (skills_dir / name).is_symlink(), f'{name}: symlinked plugin payload'
PY
}

for name in every_skill_linked no_stray_links readme_installs_every_skill readme_adding_step readme_installs_opencode \
    skills_name_kiro_files all_hosts_discover_same_skills marketplace_packages_agree; do
    failed_here=0
    echo "$name"
    "$name"
    if [ "$failed_here" = 1 ]; then
        failures=$((failures + 1))
        echo "  FAIL"
    else
        echo "  ok"
    fi
done

echo "$failures failed"
[ "$failures" = 0 ]
