document.getElementById('searchForm').addEventListener('submit', async function (e) {
    e.preventDefault();

    const make = document.getElementById('make').value;
    const model = document.getElementById('model').value;
    const year = document.getElementById('year').value;

    try {
        const response = await fetch(`/motorcycle/parts?make=${make}&model=${model}&year=${year}`);
        const data = await response.json();

        const resultsDiv = document.getElementById('results');
        resultsDiv.innerHTML = ''; // Clear previous results

        if (response.ok) {
            if (data.length > 0) {
                const table = document.createElement('table');
                const headerRow = document.createElement('tr');
                ['Part Name', 'Part Type', 'Attribute', 'Retailer', 'Website', 'Price'].forEach(header => {
                    const th = document.createElement('th');
                    th.textContent = header;
                    headerRow.appendChild(th);
                });
                table.appendChild(headerRow);

                data.forEach(part => {
                    const row = document.createElement('tr');
                    row.innerHTML = `
                        <td>${part.Part_Name}</td>
                        <td>${part.Part_Type}</td>
                        <td>${part.Part_Attribute}</td>
                        <td>${part.Retailer_Name}</td>
                        <td><a href="${part.Retailer_Website}" target="_blank">${part.Retailer_Website}</a></td>
                        <td>${part.Retailer_Price}</td>
                    `;
                    table.appendChild(row);
                });

                resultsDiv.appendChild(table);
            } else {
                resultsDiv.textContent = 'No parts found for the specified motorcycle.';
            }
        } else {
            resultsDiv.textContent = `Error: ${data.error || 'Failed to fetch data.'}`;
        }
    } catch (error) {
        document.getElementById('results').textContent = `Error: ${error.message}`;
    }
});