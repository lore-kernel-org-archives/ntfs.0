Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984162;
	b=F62I47onIj9KnUOm/bsdZEH5YrLHH2JVzwmwhFVVmr08uuSQJ+lG2AZmrLi10mwFJmaK
	 eanV02xIItXRgFfLYJG9X8Pe1XMD6Jmww+Zi7CHAeP3TeR/58VpkLH8CX/kIZeSMjoFLt
	 p7b0YxwdAVe6H/JDqbS/voVz8IEed/4POCGFIw2o+Hbm30n4E/LIlRjKB7vav8xfIvlI8
	 /M2z57ZOTkqJ3Ifu8x8rsFiFuWhX9yBYrORavD7dRxVr4XEBrx8EtD4XsGpmG+lcq9RPC
	 eSM7HNsJrtA8BsjXskTpfROzN4kbJD+2A6r83FTuuVugBUepSvy5O7tdRsnP5PW6dHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1fzWhdegFC0kkC1Oaj3vBJwbzM51dP0xYdhnKt+zb98=;
	b=pHLSN9XSqJtw1xmogMuMBhaUShXfMIaAthaFwZixoHp5Jfjme/Ig9dQytK+WQbJSDqnz
	 7o+/QZSa7X2Kb/lTAxnUlWE3V7aADPJQOZU8uqJpwCy6MJnwsLyrrv8hn3caP03pzdGdH
	 VYR3kXpJagXf4DyKy9tUfSw+rDeXejrQoeyRdLgfrkiA7DexvQKiTkuclf5M6SfPQLmv/
	 HAAGLxwzIIX7hz9TvmTwLnE7CxOC/KrkRLdRJR9D+DboOT07OBsBP29LjUFvKiW8tvmb8
	 mQP/Wh4h0P7z1TCmcSsxRKH26rFEXvEdsfpDQN6Z8enw3TTC2B+aBrAgY/XIC++YkTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOrZ7EeR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D7E606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 10:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOrZ7EeR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3295A1F0092B;
	Fri, 11 Dec 2026 10:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984162;
	bh=1fzWhdegFC0kkC1Oaj3vBJwbzM51dP0xYdhnKt+zb98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aOrZ7EeRgd/jXsEUwPoFcfcRjhp9woMIO4Mfu59nYN6NUSS7/camA1MCxnSCpkTDz
	 9tXxGAFuWH3bAbQhZrj+6noFD8UrrS6lY6iBJHqArZ2g8eAKlrg84k1gZgrkTMfggY
	 i7VmhQBDxVLDcKunkMhhLOIEVFO92fxDHdb1C72iiY7hpiqmLycNL9BFWI5mHLT0EI
	 URi7B3tJY7Qh8wVm0H17psrVruIlzJoCNVbtRhp7i6HopF6BJnvUL8My4/ptPjBq1R
	 SU9Bpw5hEylh5lXWRilPmBE+eAlSj9OA0yiRhCQ403747Eey1xMma7vI20IWGoNHQR
	 rG58KSc7x+ykw==
Message-ID: <sashiko-outbox-263062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/18] ntfs: release the delalloc reservations of an
 evicted inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-6-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-6-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 10:16:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional linear runlist scan on eviction in
  ntfs_evict_big_inode()
--

commit 2df859450ba688ed0bab2ae8016f24013440c0d9
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: release the delalloc reservations of an evicted inode

This commit releases delayed-allocation cluster reservations from an inode's
runlist during eviction in ntfs_evict_big_inode() and removes the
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
Can this unconditional scan of ni->runlist.rl regress eviction
performance on clean or read-only inodes?

Because ntfs_file_release() leaves ni->runlist.rl mapped until eviction,
every evicted non-resident inode (including clean files and indexed
directories) now walks its entire runlist in
__ntfs_release_delalloc_from() right before __ntfs_clear_inode() frees it.

During icache reclaim (prune_icache_sb() -> dispose_list()) or unmount,
this turns O(1) teardown into an O(N * R) scan that faults cold runlist
pages into CPU caches immediately before kvfree().

Since LCN_DELALLOC runs are only inserted in
ntfs_write_simple_iomap_begin_non_resident(), gating
ntfs_release_delalloc_evicted() on a flag bit in ni->state would keep
eviction O(1) for inodes that never had delayed allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D6
