Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962705;
	b=XSfZJfyQJLjZEJPUZ77SlA8C8m90qc02q3Du/bcLtNG/4ocGF0blAho15UVNvexEFe+E
	 lSDV+Eh4/kBF8NZMEd9cOlStZacpBmEFjaBlYMQuv4kNk5SG1froB40E7TRDPwF4JnhQl
	 eoeYvkReXD91bzE73rWC/BQugQiEvM2yj8cPE5X60AZyOSlghs1fxdBkrSQUNqZ382b2q
	 I7uIwDx6TL5WZL9ZXpSTkTuKFDrLDeWMGJey4x4qgBIKxPQu3w/m6ZYKHWM6BAzxX4y5r
	 6mBODCA0hCg/ZHRCoQ8OTwbBa/sn8oS4hRl8T2QE92eBKlwcspbzW/baksLKEy/qleA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962705;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=/r5Hcd52FGRaXjWFkDN7aTQmIv+iq3R1MwLIhuz98wI=;
	b=ZkYloyUma2vEIpZYNbYkguY7Xqsooax6c7c3Gzgq9sbsTuEJy4J3kAWYXUl7rqty9Hgy
	 68TLYUfMYtsIAtpOKzlgQI0OIVYXvUugAREDSrE2YnRLq9lTJce6qWqR67/Bi056uYdgG
	 d7LipbGBf++406jgzIHW8lp4HyXMG7FfgUZmNKD0mH5CwEYROm1lXtR28YINNucD99a/U
	 ucWv0wNsCN3qK/EPkmXSVoj5UVpIENuPzz5y2ksSi96lOsKqfxmTzwqrTuoCr+gej2BA8
	 bVuTmEb9MJ3ZA5OVTODaF9Rb8O2ZAQxpgVr3Uql4JBiiyFTsAde1FvQJKYIu4Nqi4zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZi1JmPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CC6606A31A;
	Tue, 22 Dec 2026 18:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZi1JmPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7E21F000D9;
	Tue, 22 Dec 2026 18:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962705;
	bh=/r5Hcd52FGRaXjWFkDN7aTQmIv+iq3R1MwLIhuz98wI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=kZi1JmPCZwlysFC6SE3jRZo3o14767vwlSuTZz1KImltPU8hUz0zOMuOT1xcQfk+C
	 AF4X2Yuh6H8JtN++BfkKXR6eiiAPtad+1biKo3SjnYJDq6CESSOI6AL27RJn5QeUym
	 xEsT4t/3WoCHkvMUA43GhdhcqNzeIbkmxQJTxPSTsVANI80+ExovckcyO1dQ3HSKY9
	 0Kx5Myk0l8hc0gTTVOyPjzlwLZy1McnhXYOuoVs0cUvHGknr3Mgc9IhvoM8XqOiNbc
	 yn19ed+WZfveM/m4tdhzLXgLBEbsSO+H0VEln9vF++GsLkt7HEkO4e30QYznXk3FSE
	 lmMcGS+nbbR1Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A343808236;
	Tue, 22 Dec 2026 18:05:05 +0000 (UTC)
Subject: Re: [GIT PULL] ntfs updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221123039.50363-1-linkinjeon@kernel.org>
References: <20261221123039.50363-1-linkinjeon@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221123039.50363-1-linkinjeon@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git tags/ntfs-for-7.5-rc1
X-PR-Tracked-Commit-Id: 2b1076d090983d56320f6054f2b6c2141997429a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d15593b4d6190f30519bac6f6eace514c35e0111
Message-Id: <179796270378.1050280.17067887918512036959.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:05:03 +0000
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Christian Brauner <brauner@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 21:30:39 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git tags/ntfs-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d15593b4d6190f30519bac6f6eace514c35e0111

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
