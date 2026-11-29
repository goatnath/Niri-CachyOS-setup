function gay --description "Typo handler for agy that runs a pride flag animation"
    if type -q ~/.local/bin/gay
        ~/.local/bin/gay $argv
    else if type -q gay
        command gay $argv
    else
        echo "🏳️‍🌈 You typed 'gay' (did you mean 'agy'?) 🏳️‍⚧️"
    end
end
