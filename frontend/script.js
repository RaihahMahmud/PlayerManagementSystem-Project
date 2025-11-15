function loadSection(sectionId) {
    console.log("Loading section: " + sectionId);
    const sections = document.getElementsByClassName('section');
    for (let section of sections) {
        section.style.display = 'none';
    }
    const activeSection = document.getElementById(sectionId);
    if (activeSection) {
        activeSection.style.display = 'block';
    }

    if (sectionId === 'players') {
        console.log("Fetching players");
        fetch('http://localhost/PlayerManagementProj/backend/player.php?list=true')
            .then(response => {
                if (!response.ok) throw new Error('HTTP error: ' + response.status);
                return response.json();
            })
            .then(data => {
                if (data.error) throw new Error(data.error);
                const playerList = document.getElementById('player-list');
                playerList.innerHTML = '<h3>Player List</h3><ul>' + 
                    data.map(player => {
                        return `<li>${player.name} - Age: ${player.player_age}, Role: ${player.role}, Salary: $${player.salary}</li>`;
                    }).join('') + 
                    '</ul>';
            })
            .catch(error => {
                console.error('Error fetching players:', error.message);
                alert('Error loading players: ' + error.message);
            });
    }

    if (sectionId === 'teams') {
        console.log("Fetching teams");
        fetch('http://localhost/PlayerManagementProj/backend/team.php?list=1')
            .then(response => {
                if (!response.ok) throw new Error('HTTP error: ' + response.status);
                return response.json();
            })
            .then(data => {
                if (data.error) throw new Error(data.error);
                const teamList = document.getElementById('team-list');
                teamList.innerHTML = '<h3>Team List</h3><ul>' + 
                    data.map(team => `<li>${team.team_name} - Captain: ${team.first_name} ${team.last_name}</li>`).join('') + 
                    '</ul>';
            })
            .catch(error => {
                console.error('Error fetching teams:', error.message);
                alert('Error loading teams: ' + error.message);
            });
    }

    if (sectionId === 'matches') {
        console.log("Fetching matches");
        fetch('http://localhost/PlayerManagementProj/backend/match.php?list=1')
            .then(response => {
                if (!response.ok) throw new Error('HTTP error: ' + response.status);
                return response.json();
            })
            .then(data => {
                if (data.error) throw new Error(data.error);
                const matchList = document.getElementById('match-list');
                matchList.innerHTML = '<h3>Match List</h3><ul>' + 
                    data.map(match => `<li>${match.match_date} - ${match.match_location} (${match.match_status})</li>`).join('') + 
                    '</ul>';
            })
            .catch(error => {
                console.error('Error fetching matches:', error.message);
                alert('Error loading matches: ' + error.message);
            });
    }

    if (sectionId === 'scores') {
        console.log("Fetching scores");
        fetch('http://localhost/PlayerManagementProj/backend/score.php?list_scores=1')
            .then(response => {
                if (!response.ok) throw new Error('HTTP error: ' + response.status);
                return response.json();
            })
            .then(data => {
                if (data.error) throw new Error(data.error);
                const scoreList = document.getElementById('score-list');
                scoreList.innerHTML = '<h3>Match Scores</h3><ul>' + 
                    data.map(score => `<li>${score.match_date} - ${score.team_name} vs ${score.opponent_name}: ${score.team_score} - ${score.opponent_score} (${score.match_location})</li>`).join('') + 
                    '</ul>';
            })
            .catch(error => {
                console.error('Error fetching scores:', error.message);
                alert('Error loading scores: ' + error.message);
            });
    }

    if (sectionId === 'payments') {
        console.log("Fetching payments");
        fetch('http://localhost/PlayerManagementProj/backend/payment.php?list=1')
            .then(response => {
                if (!response.ok) throw new Error('HTTP error: ' + response.status);
                return response.json();
            })
            .then(data => {
                if (data.error) throw new Error(data.error);
                const paymentList = document.getElementById('payment-list');
                paymentList.innerHTML = '<h3>Payment History</h3><ul>' + 
                    data.map(payment => `<li>${payment.first_name} ${payment.last_name} - ${payment.payment_date}: $${payment.bonus}</li>`).join('') + 
                    '</ul>';
            })
            .catch(error => {
                console.error('Error fetching payments:', error.message);
                alert('Error loading payments: ' + error.message);
            });
    }

    if (sectionId === 'performance') {
        console.log("Fetching performance");
        fetch('http://localhost/PlayerManagementProj/backend/performance.php?analyze=1')
            .then(response => {
                if (!response.ok) throw new Error('HTTP error: ' + response.status);
                return response.json();
            })
            .then(data => {
                if (data.error) throw new Error(data.error);
                const performanceList = document.getElementById('performance-list');
                performanceList.innerHTML = '<h3>Performance Analysis</h3><ul>' + 
                    data.map(perf => `<li>${perf.first_name} ${perf.last_name} - Goals: ${perf.total_goals}, Assists: ${perf.total_assists}</li>`).join('') + 
                    '</ul>';
            })
            .catch(error => {
                console.error('Error fetching performance:', error.message);
                alert('Error loading performance: ' + error.message);
            });
    }
}

function loadOverviewData() {
    console.log("Loading overview data");

    // Players
    fetch('http://localhost/PlayerManagementProj/backend/player.php?list=true')
        .then(response => {
            console.log('Player fetch status:', response.status);
            if (!response.ok) throw new Error('HTTP error: ' + response.status);
            return response.text().then(text => {
                console.log('Player raw response:', text);
                return JSON.parse(text);
            });
        })
        .then(data => {
            console.log('Player data:', data);
            if (data.error) throw new Error(data.error);
            const tbody = document.querySelector('#players-table tbody');
            tbody.innerHTML = data.length > 0 ? data.map(player => `
                <tr>
                    <td>${player.name}</td>
                    <td>${player.email || '-'}</td>
                    <td>${player.contact_number || '-'}</td>
                    <td>${player.address || '-'}</td>
                    <td>${player.player_age}</td>
                    <td>${player.role}</td>
                    <td>$${player.salary}</td>
                </tr>
            `).join('') : '<tr><td colspan="7">No players found</td></tr>';
        })
        .catch(error => {
            console.error('Error fetching players:', error.message);
            alert('Error loading players: ' + error.message);
            const tbody = document.querySelector('#players-table tbody');
            tbody.innerHTML = '<tr><td colspan="7">Error loading players</td></tr>';
        });

    // Teams
    fetch('http://localhost/PlayerManagementProj/backend/team.php?list=1')
        .then(response => {
            console.log('Team fetch status:', response.status);
            if (!response.ok) throw new Error('HTTP error: ' + response.status);
            return response.text().then(text => {
                console.log('Team raw response:', text);
                return JSON.parse(text);
            });
        })
        .then(data => {
            console.log('Team data:', data);
            if (data.error) throw new Error(data.error);
            const tbody = document.querySelector('#teams-table tbody');
            tbody.innerHTML = data.length > 0 ? data.map(team => `
                <tr>
                    <td>${team.team_name}</td>
                    <td>${team.match_id}</td>
                    <td>${team.first_name} ${team.last_name}</td>
                </tr>
            `).join('') : '<tr><td colspan="3">No teams found</td></tr>';
        })
        .catch(error => {
            console.error('Error fetching teams:', error.message);
            alert('Error loading teams: ' + error.message);
            const tbody = document.querySelector('#teams-table tbody');
            tbody.innerHTML = '<tr><td colspan="3">Error loading teams</td></tr>';
        });

    // Matches
    fetch('http://localhost/PlayerManagementProj/backend/match.php?list=1')
        .then(response => {
            console.log('Match fetch status:', response.status);
            if (!response.ok) throw new Error('HTTP error: ' + response.status);
            return response.text().then(text => {
                console.log('Match raw response:', text);
                return JSON.parse(text);
            });
        })
        .then(data => {
            console.log('Match data:', data);
            if (data.error) throw new Error(data.error);
            const tbody = document.querySelector('#matches-table tbody');
            tbody.innerHTML = data.length > 0 ? data.map(match => `
                <tr>
                    <td>${match.match_date}</td>
                    <td>${match.match_location}</td>
                    <td>${match.match_status}</td>
                </tr>
            `).join('') : '<tr><td colspan="3">No matches found</td></tr>';
        })
        .catch(error => {
            console.error('Error fetching matches:', error.message);
            alert('Error loading matches: ' + error.message);
            const tbody = document.querySelector('#matches-table tbody');
            tbody.innerHTML = '<tr><td colspan="3">Error loading matches</td></tr>';
        });

    // Scores
    fetch('http://localhost/PlayerManagementProj/backend/score.php?list_scores=1')
        .then(response => {
            console.log('Score fetch status:', response.status);
            if (!response.ok) throw new Error('HTTP error: ' + response.status);
            return response.text().then(text => {
                console.log('Score raw response:', text);
                return JSON.parse(text);
            });
        })
        .then(data => {
            console.log('Score data:', data);
            if (data.error) throw new Error(data.error);
            const tbody = document.querySelector('#scores-table tbody');
            tbody.innerHTML = data.length > 0 ? data.map(score => `
                <tr>
                    <td>${score.match_date}</td>
                    <td>${score.team_name}</td>
                    <td>${score.opponent_name}</td>
                    <td>${score.team_score} - ${score.opponent_score}</td>
                    <td>${score.match_location}</td>
                </tr>
            `).join('') : '<tr><td colspan="5">No scores found</td></tr>';
        })
        .catch(error => {
            console.error('Error fetching scores:', error.message);
            alert('Error loading scores: ' + error.message);
            const tbody = document.querySelector('#scores-table tbody');
            tbody.innerHTML = '<tr><td colspan="5">Error loading scores</td></tr>';
        });

    // Payments
    fetch('http://localhost/PlayerManagementProj/backend/payment.php?list=1')
        .then(response => {
            console.log('Payment fetch status:', response.status);
            if (!response.ok) throw new Error('HTTP error: ' + response.status);
            return response.text().then(text => {
                console.log('Payment raw response:', text);
                return JSON.parse(text);
            });
        })
        .then(data => {
            console.log('Payment data:', data);
            if (data.error) throw new Error(data.error);
            const tbody = document.querySelector('#payments-table tbody');
            tbody.innerHTML = data.length > 0 ? data.map(payment => `
                <tr>
                    <td>${payment.first_name} ${payment.last_name}</td>
                    <td>${payment.payment_date}</td>
                    <td>$${payment.Salary}</td>
                    <td>$${payment.bonus}</td>
                </tr>
            `).join('') : '<tr><td colspan="4">No payments found</td></tr>';
        })
        .catch(error => {
            console.error('Error fetching payments:', error.message);
            alert('Error loading payments: ' + error.message);
            const tbody = document.querySelector('#payments-table tbody');
            tbody.innerHTML = '<tr><td colspan="4">Error loading payments</td></tr>';
        });

    // Performance
    fetch('http://localhost/PlayerManagementProj/backend/performance.php?analyze=1')
        .then(response => {
            console.log('Performance fetch status:', response.status);
            if (!response.ok) throw new Error('HTTP error: ' + response.status);
            return response.text().then(text => {
                console.log('Performance raw response:', text);
                return JSON.parse(text);
            });
        })
        .then(data => {
            console.log('Performance data:', data);
            if (data.error) throw new Error(data.error);
            const tbody = document.querySelector('#performance-table tbody');
            tbody.innerHTML = data.length > 0 ? data.map(perf => `
                <tr>
                    <td>${perf.first_name} ${perf.last_name}</td>
                    <td>${perf.match_id}</td>
                    <td>${perf.goal_scored}</td>
                    <td>${perf.assist}</td>
                    <td>${perf.time_played} min</td>
                    <td>${perf.shots_on_target}</td>
                </tr>
            `).join('') : '<tr><td colspan="6">No performance data found</td></tr>';
        })
        .catch(error => {
            console.error('Error fetching performance:', error.message);
            alert('Error loading performance: ' + error.message);
            const tbody = document.querySelector('#performance-table tbody');
            tbody.innerHTML = '<tr><td colspan="6">Error loading performance</td></tr>';
        });
}

document.addEventListener('DOMContentLoaded', () => {
    console.log("DOM loaded");

    // Load overview data if on overview.html
    if (document.querySelector('.overview-container')) {
        console.log("Detected overview.html, loading data");
        loadOverviewData();
    }

    // Only attach form listeners on dashboard.html
    if (document.querySelector('.dashboard-container')) {
        console.log("Detected dashboard.html, setting up form listeners");

        const scoreForm = document.getElementById('score-form');
        if (scoreForm) {
            console.log("Score form found, attaching submit listener");
            scoreForm.addEventListener('submit', async (event) => {
                console.log("Score form submitted");
                event.preventDefault();
                const formData = new FormData(scoreForm);
                const teamId = formData.get('team_id');
                const opponentName = formData.get('opponent_name');
                const teamScore = formData.get('team_score');
                const opponentScore = formData.get('opponent_score');
                try {
                    console.log("Fetching team name for team_id: " + teamId);
                    const teamResponse = await fetch(`http://localhost/PlayerManagementProj/backend/team.php?team_id=${teamId}`);
                    if (!teamResponse.ok) {
                        throw new Error('Failed to fetch team name: HTTP ' + teamResponse.status);
                    }
                    const teamData = await teamResponse.json();
                    const teamName = teamData.team_name || 'Your Team';
                    console.log("Submitting score to score.php");
                    const response = await fetch('http://localhost/PlayerManagementProj/backend/score.php', {
                        method: 'POST',
                        body: formData
                    });
                    if (!response.ok) {
                        throw new Error('Failed to record score: HTTP ' + response.status);
                    }
                    console.log("Showing confirmation message");
                    const confirmation = document.getElementById('score-confirmation');
                    confirmation.textContent = `${teamName} ${teamScore}:${opponentScore} ${opponentName} recorded!`;
                    confirmation.style.display = 'block';
                    setTimeout(() => {
                        confirmation.style.opacity = '0';
                        setTimeout(() => {
                            confirmation.style.display = 'none';
                            confirmation.style.opacity = '1';
                        }, 500);
                    }, 3000);
                    console.log("Refreshing score list");
                    fetch('http://localhost/PlayerManagementProj/backend/score.php?list_scores=1')
                        .then(res => {
                            if (!res.ok) throw new Error('HTTP error: ' + res.status);
                            return res.json();
                        })
                        .then(data => {
                            if (data.error) throw new Error(data.error);
                            const scoreList = document.getElementById('score-list');
                            scoreList.innerHTML = '<h3>Match Scores</h3><ul>' + 
                                data.map(score => `<li>${score.match_date} - ${score.team_name} vs ${score.opponent_name}: ${score.team_score} - ${score.opponent_score} (${score.match_location})</li>`).join('') + 
                                '</ul>';
                        })
                        .catch(error => console.error('Error refreshing score list:', error.message));
                    console.log("Resetting score form");
                    scoreForm.reset();
                } catch (error) {
                    console.error('Error recording score:', error.message);
                    const confirmation = document.getElementById('score-confirmation');
                    confirmation.textContent = 'Error recording score: ' + error.message;
                    confirmation.style.backgroundColor = '#e63946';
                    confirmation.style.display = 'block';
                    setTimeout(() => {
                        confirmation.style.display = 'none';
                        confirmation.style.backgroundColor = '#28a745';
                    }, 3000);
                }
            });
        }

        const playerForm = document.getElementById('player-form');
        if (playerForm) {
            console.log("Player form found, attaching submit listener");
            playerForm.addEventListener('submit', async (e) => {
                console.log("Player form submitted");
                e.preventDefault();
                const formData = new FormData(e.target);
                try {
                    const response = await fetch('http://localhost/PlayerManagementProj/backend/player.php', {
                        method: 'POST',
                        body: formData
                    });
                    if (!response.ok) throw new Error('HTTP error: ' + response.status);
                    const data = await response.json();
                    if (data.success) {
                        alert('Player added successfully!');
                        e.target.reset();
                        console.log("Refreshing player list");
                        fetch('http://localhost/PlayerManagementProj/backend/player.php?list=true')
                            .then(res => {
                                if (!res.ok) throw new Error('HTTP error: ' + res.status);
                                return res.json();
                            })
                            .then(players => {
                                if (players.error) throw new Error(players.error);
                                const playerList = document.getElementById('player-list');
                                playerList.innerHTML = '<h3>Player List</h3><ul>' + 
                                    players.map(p => {
                                        return `<li>${p.name} - Age: ${p.player_age}, Role: ${p.role}, Salary: $${p.salary}</li>`;
                                    }).join('') + 
                                    '</ul>';
                            })
                            .catch(error => {
                                console.error('Error refreshing player list:', error.message);
                                alert('Error refreshing player list: ' + error.message);
                            });
                    } else {
                        alert('Error: ' + data.error);
                    }
                } catch (error) {
                    console.error('Error submitting player form:', error.message);
                    alert('Error submitting player: ' + error.message);
                }
            });
        }
    }
});