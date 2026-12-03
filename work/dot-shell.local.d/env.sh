export PATH="$HOME/.icafe/bin:$PATH"
export PATH=/Users/chenbao/.baidu-cc/baidu-cc/bin:$PATH
export DOTNET_ROOT=/opt/homebrew/Cellar/dotnet/10.0.102/libexec

# ducc: 关闭"连续重复执行相同命令"拦截（duplicate-detector hook，默认阈值 5）
export DUPLICATE_MAX_CONSECUTIVE=999999

export HOMEBREW_BOTTLE_DOMAIN=https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles
export HOMEBREW_API_DOMAIN=https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api
export HOMEBREW_NO_AUTO_UPDATE=1

export PATH="/Users/chenbao/.local/bin:$PATH"

# oneskill-cli PATH
export PATH="/Users/chenbao/Desktop/x/.oneskill-cli:$PATH"

# icode
export PATH="/Users/chenbao/.icode/bin:$PATH"
alias icode-cli='icode'

# icode completion
fpath=(/Users/chenbao/.zsh/completions $fpath)
autoload -Uz compinit && compinit

# icafe-cli 自动补全
[ -f "/Users/chenbao/.icafe-cli/completions/icafe-cli.zsh" ] && source "/Users/chenbao/.icafe-cli/completions/icafe-cli.zsh"

# icafe-cli PATH
export PATH="/Users/chenbao/.icafe-cli/bin:$PATH"
