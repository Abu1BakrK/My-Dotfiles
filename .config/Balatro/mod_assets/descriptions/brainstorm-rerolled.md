<h1>Brainstorm Rerolled</h1>
<p>This is a fork of both <a href="https://github.com/OceanRamen/Brainstorm">Brainstorm</a> created by <a href="https://github.com/OceanRamen">OceanRamen</a> as well as <a href="https://github.com/SpectralPack/Immolate">Immolate</a> please give credit to them as I have simply modified the hard work they did</p>
<h1>/!\ Not compatible with macOS /!\</h1>
<h2>Description</h2>
<p>This repository houses both the code for the brainstorm mod as well as the code for the C++ version of the Immolate seed finder. If you would like to create your own filters simply
add the code to the Immolate.cpp file, update the brainstorm endpoints to include whatever you need and then build it. This will generate a dll
that you can then place in the mods folder of balatro. The brainstorm mod will automatically detect the dll and use it, though you will need to update the brainstorm.lua and ui.lua
in order to properly use your new options</p>
<h2>Features</h2>
<h3>Save-States</h3>
<p>Brainstorm has the capability to save up to 5 save-states through the use of in-game key binds.</p>
<blockquote>
<p>To create a save-state: Hold <code>z + 1-5</code>
To load a save-state:	Hold <code>x + 1-5</code></p>
</blockquote>
<p>Each number from 0 - 5 corresponds to a save slot. To overwrite an old save, simply create a new save-state in it's slot.</p>
<h3>Fast Rerolling</h3>
<p>Brainstorm allows for super-fast rerolling through the use of an in-game key bind.</p>
<blockquote>
<p>To fast-roll:	Press <code>Ctrl + r</code></p>
</blockquote>
<h3>Auto-Rerolling</h3>
<p>Brainstorm can automatically reroll for parameters as specified by the user.
You can edit the Auto-Reroll parameters in the Brainstorm in-game settings page.</p>
<blockquote>
<p>To Auto-Reroll:	Press <code>Ctrl + a</code></p>
</blockquote>
<h3>Various Filters</h3>
<p>In addition to the original filters from brainstorm I have added a few more filters that can help facilitate Crimson Bean or simply an easy early game</p>
<p>ANTE 8 BEAN: This ensures you get a Turtle Bean within the first 150 items in the shop<br />
LATE BURGLAR: This ensures there is a burglar within the first 50-150 cards in the ante 6, 7, or 8 shop<br />
RETCON: This ensures that the retcon voucher appears before or in ante 8<br />
EARLY COPY + MONEY: This ensures that between the shop and the packs in ante 1 you get a brainstorm, blueprint, and some form of money generation</p>
<h3>Custom Filtering</h3>
<p>I have added some basic code and an example to go off of to create custom filters. I have set it up so that custom filters will override any other selected filter to avoid crashes. If you want to use
the mod as originally created simply keep the custom filters set to "No Filter". If you want to create your own custom filters you will need to edit immolate.cpp and immolate.hpp to add your custom filter similar to how I added the "Negative Blueprint" filter
once added there you can build it and then copy the resulting dll into the brainstorm mod folder. Then you need to update the ui.lua and brainstorm.lua too add your new filter to the list.</p>
<h4>Adding Custom Filters</h4>
<ol>
<li>Open immolate.hpp
<ol>
<li>Add the name of your new filter to <code>enum class customFilters</code></li>
<li>Add a new case in <code>inline std::string filterToString(customFilters f)</code> for your new filter</li>
<li>add a new if statement in <code>inline customFilters stringToFilter(std::string i)</code> for your new filter</li>
</ol>
</li>
<li>Open immolate.cpp
<ol>
<li>Add a new case in the switch statement for your filter to <code>long filter(Instance inst)</code></li>
<li>Add corresponding code inside of that case for your custom filter</li>
</ol>
</li>
<li>Save and build the C++ code and copy the resulting dll into the brainstorm mod folder</li>
<li>Open ui.lua
<ol>
<li>Add a new entry to the <code>local custom_filter_list</code> corresponding to your new filter</li>
<li>Add a new entry to the <code>local custom_filter_keys</code> corresponding to your new filter</li>
</ol>
</li>
<li>Save ui.lua and run the game</li>
<li>Your new filter should now be usable in the brainstorm settings</li>
</ol>
