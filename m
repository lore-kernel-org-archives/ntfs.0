Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975015;
	b=YeuV7pU0/TOKK4QzdVmKgCfE412j7zhW8yORvNretbhMeR66UiNtgndId35Gf59yhpb+
	 +C44sq0EzsQw2lkz2SXrorKj/w7XWyLdgJnUycNBNBv6NGf/qcPlpUflvj5HmNeUuBWHe
	 N2f82YoPfq7DksIOy5t13N8/HfI0MKhFG0gyaVDZEOXLfbqNQL2f1/oq8rWvtl9oueobG
	 p0lWRDzRObuNuOqfK7An1dhgMA+YlLluWUp4p3XJSkwe24mbQCWUiX4zM1jc+xN+p9JhD
	 Slz3YUySRGhHs27kgeXJzuowV4rfvmjaEvBE3a2AiWMcp/nEMMxaOdjeD4p7QHDsJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975015;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=jQ1OLM5N3nT+Q99omKB7+hgTq87KRaPLzfahZ/MnYYU=;
	b=wEzJq66ZmWDjIo+2Iu8yDeo6ag2Dn+Zx52eJ23xfnUaq8oo9e9wiIEH1MjW41ww7LxSe
	 5tRWYDSTOPIPiV7j3rv2ujMumD3aTNZ8O5j1Cc+IuerMFSf0j+94H/emrjHXjxhFuxdFo
	 4pxCOgwjFPzLHumOd0SPk5AwlyZFOx51iWfprag3xkeoWg+AJHTtWSE4nuXeKN7OiRbSb
	 VjbHDd0vV27AvAkN/KZrefz06BQ4/kUkf7HMbXjKWGEn/1fvWV1/fVDRpTksBTodjybU1
	 UMG2wi/+bOUDRgjEDP2IMKTKScwBIS0EjpIOKU5f34nkLCTHbzCk1XyXtGuYewJISmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAo6hnf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB55606A32E;
	Sun, 29 Nov 2026 17:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAo6hnf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1431F00933;
	Sun, 29 Nov 2026 17:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795975015;
	bh=jQ1OLM5N3nT+Q99omKB7+hgTq87KRaPLzfahZ/MnYYU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=PAo6hnf7VcfKbkI30dzS0cVVML6kIl7O2nhSzWopdZPnToG/epXHUR0ldkpXDmrei
	 cxXOLXo4ctSjLTJldfgnGIBp/CeWf0nKo8b2rnRILz+xlC5HVdm7HXqZF0fBR7PZ/i
	 NFzPxVV3B3+XM51CuEjAkFV4qRoXPMDW4ZlBqhZOrIy5jxfepAZ8/OqBXORY93YiTN
	 ckKZcEW0cha1wgAu3RP8EMo6LvZlENXvD6oRAUYUQ2YdAUvZVw+GPKWdthfaIU/KxW
	 ClAnOHL2QxG/58ZkZ8wW6dbPRtfUBsSRbSmhq9dr2yahiRSP9CGItSjUpDBscSo3Us
	 KL6hr4pL/ehNA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346A0392E9E1;
	Sun, 29 Nov 2026 17:56:55 +0000 (UTC)
Subject: Re: [GIT PULL] ntfs fixes for 7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAKYAXd_fqxJ80-cfmdi5J0aGWnu0WichbRzGS2LM-1xxT+oqsQ@mail.gmail.com>
References: <CAKYAXd_fqxJ80-cfmdi5J0aGWnu0WichbRzGS2LM-1xxT+oqsQ@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAKYAXd_fqxJ80-cfmdi5J0aGWnu0WichbRzGS2LM-1xxT+oqsQ@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git tags/ntfs-for-7.4-rc5
X-PR-Tracked-Commit-Id: ea04295b4f1f4c40b955e85f432ddde72f659ee3
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
Message-Id: <179597501372.2379583.11971938476966639438.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 17:56:53 +0000
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, "open list:NTFS FILESYSTEM" <ntfs@lists.linux.dev>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Sun, 29 Nov 2026 15:07:18 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git tags/ntfs-for-7.4-rc5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ca20d5a011d35fc25e328fe31ac47f7aae557c5a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
