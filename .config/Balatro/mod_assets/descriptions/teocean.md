<div align="center">
    <h1> 🌏TEOcean Localization Framework🌎 </h1>
    <p>Also is a language pack</p>
    <p><a href="https://github.com/mleaf233/TEOcean/blob/main/README_zh_CN.md">简体中文</a> &nbsp;&nbsp; English</p>
    <img src="https://img.shields.io/github/license/mleaf233/TEOcean">
    <a href="https://github.com/mleaf233/TEOcean/issues"><img src="https://img.shields.io/badge/contributions-welcome-brightgreen.svg?style=flat"></a>
</div>
<hr />
<h2>Introdution</h2>
<p>A lightweight localization framework for mods in the Balatro/SMODS, which also functions as a language pack.</p>
<h2>Use Cases</h2>
<ul>
<li>Fill in missing localization for a mod</li>
<li>Override the original translations of a mod</li>
<li>Apply a unified translation across multiple mods</li>
<li>When a target mod is still under active development and its localization files change frequently, making PRs inconvenient</li>
</ul>
<h2>How It Works</h2>
<p>Translation files under <code>impl/mods/&lt;modid&gt;/localization/</code> are merged into the corresponding target mod’s <code>localization/</code> directory, allowing unified translations to override or supplement the originals in-game.</p>
<h2>Features</h2>
<ul>
<li><strong>Merge by modid</strong>: Iterates over <code>SMODS.mod_list</code> and only performs merging for mods that exist in the workspace at <code>impl/mods/&lt;modid&gt;/</code></li>
<li><strong>Backup original files (once only)</strong>: Before the first merge, the target mod’s existing <code>localization/&lt;lang&gt;.lua</code> / <code>.json</code> files are copied to <code>impl/backup/&lt;modid&gt;/localization/</code>. If a backup already exists, it is skipped to ensure the backup always represents the “original” localization files</li>
<li><strong>Skip meaningless writes</strong>: Before writing, the merged result is normalized for newlines and trailing whitespace and compared with the existing file. If they are identical, no write or backup is performed</li>
<li><strong>Hot reload</strong>: Supports execution when clicking the “Manual Reload” button in the mod configuration menu in-game</li>
</ul>
<h2>How to Use</h2>
<h3>Method 1</h3>
<ul>
<li>Like any other mod, simply copy the entire project folder into <code>%AppData%/Balatro/mods</code></li>
</ul>
<h3>Method 2 (Hot Reload)</h3>
<ol>
<li>Launch the game.</li>
<li>Open the main menu → Mods.</li>
<li>Select the mod(this mod itself is <strong>The Eighth Ocean</strong>) and enter the <code>Config</code> tab.</li>
<li>Click the <strong>Manual Reload</strong> button to trigger merging and reload.</li>
</ol>
<blockquote>
<p>Note: The initial backup preserves the original files of the target mod at the moment it is triggered.<br />
To force a fresh backup of the original files, manually delete the corresponding backup files under<br />
<code>impl/backup/&lt;modid&gt;/localization/</code>, then click Manual Reload again.</p>
</blockquote>
<h2>Development</h2>
<ul>
<li>The merge logic is implemented in <code>mod.lua</code>, in the function <code>merge_impl_mod_localizations()</code>, which handles reading, merging, serialization, and writing.</li>
<li>To support additional mods, create a new folder under <code>impl/mods/</code> according to the modid. Refer to the existing examples for details.</li>
<li>It is recommended to ensure this mod loads with higher priority than the mods it adapts.</li>
</ul>
<h2>Directory Structure</h2>
<ul>
<li><code>impl/mods/&lt;modid&gt;/localization/</code> — Source of your override/supplemental translations</li>
<li><code>impl/backup/&lt;modid&gt;/localization/</code> — Automatic backup of the target mod’s original localization (backed up once only)</li>
<li>Target write path: <code>&lt;target_mod_path&gt;/localization/&lt;lang&gt;.lua</code></li>
</ul>
<h2>Troubleshooting</h2>
<ul>
<li>If no backup or output is generated after clicking the button, check the game startup logs (console output) for entries prefixed with <code>[TEOcean Language Packs]</code>.</li>
<li>Ensure the target mod’s <code>localization/</code> directory is writable.</li>
<li>If the localization still does not take effect after merging, confirm that the selected in-game language (<code>G.SETTINGS.language</code>) matches the merged language file (e.g. <code>zh_CN.lua</code>).</li>
</ul>
<h2>License</h2>
<ul>
<li>This project is licensed under GPLv3.</li>
<li>Please comply with each mod’s individual license terms. This mod only modifies the target mod’s <code>localization</code> files locally; make backups when necessary and obtain the original author’s permission before distribution.</li>
</ul>
