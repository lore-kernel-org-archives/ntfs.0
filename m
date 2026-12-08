Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757884;
	b=NhDy+pamK0ZUrtp7c3m01BRQnSRSONDz6SOuaQ7OoQtb+GyzcfE5xu7vaLHBJIhQiKip
	 Dp31btzzD7+CvssisaE4BLdQlex4E4Pq8hYRjtIfsoqG/vh8NjEiYDpAy0X5Aw2XPJlfJ
	 OsKsGo3wilqqdHgxixfC1QqRITeNp0py8arNG4Ppm3AmK1zIYRPMQxDKUJeNGVde9n32q
	 NWoBIKb+kgNqSYdsRIxHs6nZ2VYys6hqo8nyfz9iLXFqEsGObpynWuiQZ0Ya3z1Uj2xHR
	 odb6rOp1s40/cmIvVsxPRn1n9hijjPMOQ430G6PARFNq/6iadWOC4eluArXgtynvtYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PYrkp9HViBZjvVOGragOkFTbN25mL9cSLaiBLbDEq4w=;
	b=FYJM548t4fQolLa4Lz89fPr0QMPF0FiQEO0yCH7zULgjgQV3myxAhNpO8UJJ/4aCJGkx
	 9BlUhx9OqtUyKAh2IWEShd0m2pjRgQ4cSpgpFTipU+5LW6ThnDDyIUDNWkWSyTTqCn0Nt
	 hUAEe9xWLlF+o55tdmSQCRMa7EyIPlj0drhfJIkz/0PXAcbLA6FvzXXOkoal4pwY45CPO
	 7rZAQVIV6CXM8iG4XJt2AKnwEZDZHc/qkgoGhdrKfKVJYmNMBjWpmaVmBv/8ER4WP24sf
	 0dDWPe4zMsaZr5msD1XeguXQ3CK+9MU2J5joiCEUKcP1pAOqM8+NzTnJgB3f0rk5Hfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4OqQOTg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1EB606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4OqQOTg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D1A1F0092B;
	Tue,  8 Dec 2026 19:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757883;
	bh=PYrkp9HViBZjvVOGragOkFTbN25mL9cSLaiBLbDEq4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A4OqQOTggqm9mAkvc4bLmEPZIZUPjDOB1Bia8Zgx1RKYoBP/r6Vh5bO3QA/nHFaPp
	 kOHnJttZH+dvRhBGLTr57L66xVnJjJ1TnrYJkYmM6773LelXczXBer6Irzulo9x/U1
	 l1S4508v5OXc7MUGmKopqKrvNddh/3jbvN9+80eqrJ689Un0x0C+DAQH8d/VIVpgSa
	 fBbbJ0z+GEit6fsWbj//cuViGKV+ThVOmtk3i8xMvR+fkv+AkIwJEdEv0gQ6wIq0R8
	 eX5W797tF2WoMh2j9+bgX+CG/cCJxQAyhA8Uy2PqBg3v36iAFsAqmjx1AU0IMl5K46
	 36MoSmGskzoCw==
Message-ID: <sashiko-outbox-257317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/17] ntfs: release the delalloc reservations of an
 evicted inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-6-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-6-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:24:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional linear runlist scan on eviction in
  ntfs_evict_big_inode()
--

commit be064f2e7ffdc87dd07049af78a0eee277e3b203
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: release the delalloc reservations of an evicted inode

This commit releases delayed-allocation cluster reservations from the
runlist when any non-resident ntfs inode is evicted, and removes the
counter-based release from ntfs_non_resident_dealloc_clusters().

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 3aac1d7d310f8..6da51d5e69a57 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2470,6 +2469,14 @@ void ntfs_evict_big_inode(struct inode *vi)
> =20
>  	truncate_inode_pages_final(&vi->i_data);
> =20
> +	/*
> +	 * The dirty folios dropped above never reach writeback.  Give back
> +	 * the reservations of the delalloc runs they had, for named streams
> +	 * and attribute inodes as well as for base inodes.
> +	 */
> +	if (NInoNonResident(ni) && ni->runlist.rl)
> +		ntfs_release_delalloc_evicted(ni);

[Severity: Medium]
Does this scan ni->runlist.rl linearly on every evicted non-resident
inode?  Before this change, evicting a clean inode freed ni->runlist.rl in
O(1) via kvfree().

Now ntfs_evict_big_inode() walks every runlist_element in
__ntfs_release_delalloc_from(), even for clean read files and indexed
directories.  Under icache reclaim or unmount, this pulls cold runlist
pages of fragmented files into cache right before kvfree() frees them.

Since LCN_DELALLOC entries are only inserted in
ntfs_write_simple_iomap_begin_non_resident(), gating this call on a flag
in ni->state would keep eviction O(1) for inodes without delalloc runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D6
