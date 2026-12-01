Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157812;
	b=Lqvr2GmWwNDYl4qciExw65eZElxuebk2hJPp+xn4I/efHTCyG+GP7eSBHbmQBWTV+ioh
	 tiptwQTmeZIksY4mrd/L2+r3fl4EXhHRqzKlCxj9cl9FCS7sVCZQYSIs7oifx8pk1jnUs
	 QF/sIv99S+bdpvLKtgyFoW7/qnEl+wYpOeiAnbAt4zzGfWYtzLNcikbTHH0eq/l2uD/AP
	 5kZT0Q+KbwWpXOjKwgmDmEGeVmUN/OdcrJuZR00XssejZIdxu/8N1WzN9DLALE/SMN0AS
	 o3pi6fgquauQVZG3Ha3L+q5a2UzPAZLsjY8fL0h9xb85tCMEgjvlTQvN++1GNvnvE+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
	b=0JuxjoR22Ud5z/34/PXmAW8T1bbLh7mavYxilmDJnH5ZwGvP+w9sTvSxvOWYrPN8zSWA
	 g5jFEj4zYmfeFwrROVtp8tqnDBcjm0DMfX3X+On+sKiXgZ2EeyNzBQqztKdderSAYdR8L
	 oNqmdIl2CBRfln2UfXOCyOi/K4rd0lyWYG2dVXLNyzhXLa648QVTRzUkLtMkjjRrAXkSc
	 sQcjK29VQTjUp0yCiB2dJxnA1aSMelpktxBt0nqsyRlrxUgmI3w4lTHx5dzS8gCZeqCIO
	 7GbYMSymPOKSPNUIJdiEuqU4NEdoN3d3BxrosfIkycUTv2T1nAIrs2YCLsQnRMGawjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCdaVLSN;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA45606A32A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 20:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA45606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCdaVLSN
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso8001837e87.0
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 12:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157810; x=1796762610; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=VCdaVLSNsWi3sfBrxzPpbUqc2AxuzHpeBCmFtWK5ALdBiuUfQHXqLbkgDGXLFHVKCo
         WbfZkMRqmb/uhf3oZwedPeerCHm0kPVpzd43cV4oOG1lGGsYxM5fWYFxGa0ciCz/9mtq
         WTMvExQlFRaEGkjqi8AF89ArngUDRmApWUtB6iH6+hG67n4q7wo04PF0Z1M3nyo/xxQ/
         N8AzacRmjszec01B81pQn5HdsBwjLO2TRHTR81zfC8z59VdV1IUHyLzseuQleswJ3eNA
         gQVlhHL6EyaVyk7UfwqG9VHAN1gbl5RMs3fJln2yz6gmR8uclHtTbPPSBSHdpTRyc3L9
         dicw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157810; x=1796762610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=ll2jd7Q42TRvhuwQXUB6paxmed7H3wwZY30OG6kxu5lRebzguQfKPKpvmFMSKvJFRR
         ZipdYPE5eRrzGfMsNyfHzQpMpdjQy3BkmsXVlIuS2AyE7KBWK+Zz4l7KBthsbI7fHZUR
         Oec82OfN+nX4EXapEpYY5wI7p+oLJjq/tGE82PBNPm4x/f7mf6JMcb/PfWdsXrZWjSjW
         C+DTRpnM5Me2B/zmQKutAF1tfLGRvWwsaQ0RNHN1CCrTyleHxiqB+HN2ZNfCEWUYP8JT
         nzS9I5nPqPgLT1Q2irfy6rM5f9ft5M2/UcZGg4iIKyDnBh/7wbtqioJuIAQ5xv7E8VRG
         6gdw==
X-Forwarded-Encrypted: i=1; AL+hErHMi4ew119GfFZQY8U0gQVq3bs7IdgvHnVQii8qCTmRZOzqcQ7m/EzZYVjUXw6+lTkc8Ebu@lists.linux.dev
X-Gm-Message-State: APuU4Z/ub4CeHRBCtbHdJB8k9jwbldPh/+OOhl2t4ziRXEx2UaoWJE+m
	W2+TLO9JCWWrNHi5ygyyTuuzolHxIn8k0Ki6jRxXAnbFt+mI0lSx/5Sh
X-Gm-Gg: AZFdTZeu4uPU46CagWlNCr8g8BL5sBlKmSq4km/PqE2yq7zeCg0DVL9GKt+9gbpuA8D
	rjY/fpxZOZi5Or9awUOrdjCOZzE9o7mK+YUQGpJ0ScQ0Vpzd/lD33AXg/FgI7uwqbCQHJVKgIYR
	O4YWf4ghB0ovK5fu9BhvAJrPviuSZ9VDi65DrbhiFHRfs7NXzyVvhFqgIkrVI2NYYgwAeyQFr+K
	ONqEpH6DyvIb+qk/1KDEUArnpTGYLVIZ9Q1YINSZMd9LFOJWQFXdJhTSVM43uTRRWJXHqEwEplc
	XTRyHC2sLq1/KmrXkJppTAEyZjbvHFLmb/lD36QYnP91fI7KuoItP7qZwb+yaYfLmZ3lbQM+sNj
	XsGZxa6VawY5s/otUu5wGmWw4odAu4QOas5Coux3KrMDPEypjl/ycU512M83C+oYV7iiY5mhHun
	qW2bxDHv9tooLrQaF24fSSDuOW1nVhxPYFuhAEGNzBNpX3tjRkQ6Joyd4oDj+8tBw4mavg0mT1a
	vftPrxvQ658L2LDuwiLfIoLY0gtHLROTtrWtb7c3AEzGPbtt3r85kpm3BkYIznHoTE0mi1ONFQn
	CTmkTjDWPDVL0VppTEd+WnoOOrPUwGpIAXZ49PehrbceskSg+/Z7OS/v5/FrpjLS2UEu80slE8I
	QqUY1XqY13tI9ylFEwGuiHvbQkAw7YhjmcfqBlqptci4BGQEAj/YLlP1VIwRtl5f1BFgTgig1sw
	MJOQ==
X-Received: by 2002:a05:6512:1315:b0:5c1:5974:8a54 with SMTP id 2adb3069b0e04-5c1bc6f6f1bmr10921757e87.5.1796157809565;
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegclodz2eptmkr-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9cc7:5f2e:4be8:a88b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd064420sm9195357e87.71.2026.12.01.12.43.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: Amir Goldstein <amir73il@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Tue,  1 Dec 2026 22:43:28 +0200
Message-ID: <20261201204328.30892-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> However, a filesystem can only report a new flag after it has opted
> into masks, so if a new flag requires converting many filesystems,
> it may not be realistic to maintain the freeze rule.

For writable flags the freeze rule may hold if a filesystem can set
has_masks without first giving every FS_*_FL flag an xflag. The
FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
FS_IOC_SETFLAGS call that changes a flag with no xflag
(DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
read-modify-write request it got before masks. Every other set call
becomes a masked request, as in v3. With the fallback, ocfs2 sets
has_masks with only its five xflags, and all six of its other
FS_IOC_SETFLAGS flags still set and clear.

A new writable flag then needs only the masked ->fileattr_set() of each
filesystem that adds it. That filesystem sees which flags the caller
named, so it can tell a change from a bit the VFS carried over, which a
get_only_masks filesystem, fed read-modify-write requests, cannot.

My last mail said get_only_masks lets the may-share series drop the
fallback. For read-only flags it does; for writable ones the fallback
still seems needed. Could v4 take the fallback alongside get_only_masks?
On top of your diff its condition becomes
"fs_has_masks && !(...)" in fileattr_set_convert().

With both applied and ocfs2 setting has_masks, not get_only_masks, all
my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
your diff (zero rw_mask returning -EINVAL as in your tree), the
mask_to_rmw line from my last mail, the fallback and the rest of the
may-share series; x86_64 under QEMU.

Thanks,
Lauri
