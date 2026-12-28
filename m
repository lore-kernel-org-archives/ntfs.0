Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420271;
	b=hY3y3vM33Dcyuxo978b93kA4ife0fMXpHspZxvtmzlE48mPkyF0NELahjeZtiNIcNGqj
	 NIXdksgEikJGzSkShYONrWOEknkF62V03FqvM4hNW4s1vhX0tuQvlR4Y21VKa95hpRg16
	 kfTunJcGYdIQDbhi2Fd1aSso+HFmrFp5e1MqLPGAPll4y4dMFaBB00vTDWfqVjgI9D4e0
	 4d+DLfumCLZJ3wKqrvs2HJBKHpYUKyMtviXgdMuQfiAKVKhol+f7e/pilu57hzuWFcn1i
	 DT/jXVwSyhm8yR4hqtl1G4xdzSj8Jk6d42lTTnQKg9D7pU9eMpPVLc5Ituo9pUN0IaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dF3190yo1VmcCQWTEZsAdNFyT5Ht+a8RL5QfXUgsgh8=;
	b=AGD6jqUKtJS6Nf4MNrbkefOabIwO608CEELdt4Yo6g/fRp4bdAyathOgkRYQC5KOebKq
	 BYUZqKjLrdxQXhlj6s2d7HuisxR8I4t1swTamIhQ8EfQ/61wulUsOVdvIXko2ns0g2CSH
	 JDSB1NsQ7vLFcBzvwiXsOCGtk9ojYCQmaHyWI88scpOxDUlHe5xKsGhgE7U2mvuR2bOgj
	 0z+x+GbXXwX0MRgaViLIZJ6hta7NpJqP2fDtlkegjKfqPv7xoiquHiRnbmdTM74zomywF
	 /LFj/yvHKKIlVkagCDb0NIXojJdbb9Lh8OQRGvUTUDL4RsO+eIPbZFdaBBCQCfDdybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWiSr2E+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DED9606A31F
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 01:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWiSr2E+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBFB81F000D9;
	Mon, 28 Dec 2026 01:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798420270;
	bh=dF3190yo1VmcCQWTEZsAdNFyT5Ht+a8RL5QfXUgsgh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dWiSr2E+22MYIRavi6+rz8iZFXcOisoNWIapfdNKbAnDoqju1zm91haUctT5JtvfQ
	 bjOCHlGN8cI+AXdxU5yNxrCVI3mxoqXvfZ7NJEek9KAHAbruP5Bozda1qN2/H9LlUP
	 1s0rftBtUcGgEmwMyLeC/P96gptl/plj5XQRLqXhx/nuvrerxL8Jmki06+LTY+Xizx
	 LH8FuYrIZ3UtrCDjr1aIoAb0ubbTXtR+lBEIQ7wBeH3Tbij87mA5wJPaZm/axvnBZK
	 tilOSYYMSvALbXQnnEScvnXz4ItzDn3WP771KFP4JoLzGOv1/plnc0IZifyJnKKc/C
	 PL+2gxB5iPFzg==
Message-ID: <sashiko-outbox-289903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: don't pin $DATA attribute inodes in
 ntfs_writepages()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261228005939.1991017-1-wahidzk0091@gmail.com>
References: <20261228005939.1991017-1-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 01:11:10 +0000

> ntfs_writepages() holds an extra inode reference while it submits bios,
> so that the final iput() of an unlinked inode cannot wait for writeback
> from inside that writeback.
>=20
> A named stream inode is unhashed when the stream is removed. If that
> happens while the flusher writes the stream back, the iput() in
> ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
> keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
> for the writeback that this worker is running:
>=20
>   INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
>   Workqueue: writeback wb_workfn (flush-7:0)
>   Call Trace:
>    inode_wait_for_writeback+0x219/0x320
>    evict+0x2e1/0xa00
> [ ... ]
> clean. The hang also reproduces on v7.4.
>=20
> Fixes: 77dc384207d5 ("ntfs: avoid self-deadlock during inode eviction")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228005939.1991=
017-1-wahidzk0091@gmail.com?part=3D1
