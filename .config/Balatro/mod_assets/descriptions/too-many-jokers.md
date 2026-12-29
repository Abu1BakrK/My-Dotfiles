<h1>toomanyjokers</h1>
<p>Adds a UI allowing for searching of cards.</p>
<h2>Usage</h2>
<p>Press T to open TMJ.</p>
<p>Searches are loosely matched against many aspects of every card.</p>
<p>If a card checked in the search matches those, it will show up.</p>
<p>You can use multiple search terms by using commas. Virtually unlimited search terms are supported.</p>
<p>All provided search terms must match with a card for the card to show. (e.g. <code>+mult, xmult</code> will only show jokers that give both xmult and +mult, not any joker that gives either)</p>
<h2>Advanced uses</h2>
<p>There are several special search terms, surrounded by braces (<code>{}</code>). These allow you to specify more about your search. They MUST come before any non-special terms.</p>
<p><code>{any}</code></p>
<p>{any} specifies that if ANY of the search terms are matched, a card will show up. Using the example above, <code>{any}, +mult, xmult</code> will show jokers that give either +mult or xmult.</p>
<p><code>{regex}</code></p>
<p>{regex} specifies that we should use Lua's pattern matcher instead of just a raw search. Keep in mind this is Lua patterns, not actual regex.</p>
<p>Additionally, any non-special search term can be prefixed with <code>!</code> to specify that you should NOT match that search term.</p>
<p>A use of all these is as follows:</p>
<p><code>{any}, {regex}, legendary, cryptid, xmult.*hearts, !joker</code></p>
<p>Explanation: Any joker that is either legendary, is from cryptid, gives xmult AND has to do with hearts (assuming the xmult came first), or does not have "joker" anywhere in its properties.</p>
<p>Credits to Dimserene for the idea to create this mod.</p>
