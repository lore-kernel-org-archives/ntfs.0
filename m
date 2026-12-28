Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438007;
	b=s/FPRQXWI+csp3mZWfDCUIq10k6pOVr8bX+P1qUoklgUq9LTs0DgCILwpSumbwP/4PvM
	 wCz1dh6BGvrM+T8wbg3WWQ6QmSf+JXei6JYC30bTiu4O9HWSOhGS1q/Ch2k5KDk+htvzK
	 d1OfGzAA7aPofgzXMDnfycKRE3ybO4W1TIL07X0/X2wcj+I+rDxly8l86Uc+xD5aL+C/z
	 WaUDXvPivMeHf/SXh8hC0dOJwOxRMaizX9g9rG4GKUZE5/qDlD0CyotbIIaOMN16Sr0uP
	 dHcF74MgNsr54aZMDQLa+oacNACBPTY1j7s7XYVTDgN1sFnC75Lfg6ioR+biGtlNOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438007;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tWp7TZ5BuIS47mtQ7ULVZ6Q4HCHuUYgvpW5iAl8mlMQ=;
	b=Ub8DQYHbWLqzgXDOeu1TrWzypz4zdhznuDF6dXN14SpwotlfZNc+R4anNBB+mF6lhE2c
	 VkXEDdL0ltDkYk3Ij4vY1IEVbnhpxww041nL2P/jRoCovK14VlVoLNMRFoiqibhF9c+hQ
	 uL8rV8hX465FFztJN1rdoVCUGve0iue81YUWxqX3ArRboXzE1n+0m6gdA7Yl/7s5lij1+
	 i9/q53ZvYI60KC3qx/iqwCtTlaydBqvtQPUQ+TFrXHaW9snlXvrU1TmkNRq9IC295sd64
	 nT9g9yVhD7nqgTpTgkymJMxGtFOrkCpl8Woo3049QCOhS0LrD3MdkG9WDQ7rP221g0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxiPL4wU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60EA606A682
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 06:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxiPL4wU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AA841F000D9;
	Mon, 28 Dec 2026 06:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438007;
	bh=tWp7TZ5BuIS47mtQ7ULVZ6Q4HCHuUYgvpW5iAl8mlMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cxiPL4wUjef8hcSW3xmKAHKy0XCQMjsJaqg9uoD1rniA/64A7FZB228JQgGAbfYD3
	 tqP07Yl7MQ1RJjHv42qumtzUxkTmgQ28FQKFzinpS9DXAcbQSoOrCfffHzrDtyr9NY
	 +MZd5MkrKsWBes9g1KAH9ptUg8kGV3MmBAEPPvlwFRfsQE5km8kYZSBpFvC03dGo6Z
	 8x5sgtRGW682bdcwmLMxkB7GHmoEinwR9t8FAE5EVVyQfvDvL1js2e4MjTD6b+TJFH
	 jls1C4XrtGND+FSUbt8SSi1H7KzxIFIpKXT9zsff1qwyRD2jVMM1/vWtqp9aBQWTpY
	 UhX/p0hzgp4Fg==
Message-ID: <sashiko-outbox-290042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: don't pin $DATA attribute inodes in
 ntfs_writepages()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261228055344.2084116-1-wahidzk0091@gmail.com>
References: <20261228055344.2084116-1-wahidzk0091@gmail.com>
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
Date: Mon, 28 Dec 2026 06:06:46 +0000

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
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055344.2084=
116-1-wahidzk0091@gmail.com?part=3D1
